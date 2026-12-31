import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/content_seeder.dart';
import '../data/db/tus_database.dart';
import '../data/legacy_prefs_migrator.dart';
import '../data/study_repository.dart';
import '../models/tus_models.dart';

class StudyStore extends ChangeNotifier {
  StudyStore({
    TusDatabase? database,
    this._assetLoader,
    this._manifestPath = 'assets/data/content_manifest.json',
    this._assetDir = 'assets/data',
  })  : _db = database,
        _ownsDatabase = database == null;

  // Ayarlar ve sayaçlar shared_preferences'ta kalır.
  static const _kDarkModeKey = 'tus_pro_dark_mode_v1';
  static const _kBestTfStreakKey = 'tus_pro_tf_best_streak_v1';
  static const _kDailyTargetKey = 'tus_pro_daily_target_v1';

  TusDatabase? _db;
  StudyRepository? _repo;
  final bool _ownsDatabase;
  final AssetStringLoader? _assetLoader;
  final String _manifestPath;
  final String _assetDir;

  bool _isLoaded = false;
  bool _isDisposed = false;
  bool _isDarkMode = true;
  int _bestTfStreak = 0;
  int _dailyTarget = 20;

  List<McqQuestion> _mcqs = const [];
  List<FlashcardItem> _flashcards = const [];
  List<TrueFalseItem> _trueFalses = const [];
  List<StudyNote> _studyNotes = const [];
  List<BranchPerformance> _branchPerformances = const [];

  final Map<String, McqAttempt> _mcqAttempts = {};
  final Map<String, CardReviewState> _cardReviews = {};
  final Map<String, bool> _tfResults = {}; // itemId -> isCorrect
  final Map<String, int> _tfTimes = {}; // itemId -> secondsSpent
  final Set<String> _readNoteIds = {};

  bool get isLoaded => _isLoaded;
  bool get isDarkMode => _isDarkMode;
  int get bestTfStreak => _bestTfStreak;
  int get dailyTarget => _dailyTarget;

  List<McqQuestion> get mcqs => _mcqs;
  List<FlashcardItem> get flashcards => _flashcards;
  List<TrueFalseItem> get trueFalses => _trueFalses;
  List<StudyNote> get studyNotes => _studyNotes;

  Map<String, McqAttempt> get mcqAttempts => Map.unmodifiable(_mcqAttempts);
  Map<String, CardReviewState> get cardReviews =>
      Map.unmodifiable(_cardReviews);
  Map<String, bool> get tfResults => Map.unmodifiable(_tfResults);
  Map<String, int> get tfTimes => Map.unmodifiable(_tfTimes);
  Set<String> get readNoteIds => Set.unmodifiable(_readNoteIds);

  int get readNotesCount =>
      _studyNotes.where((n) => _readNoteIds.contains(n.id)).length;

  bool isNoteRead(String noteId) => _readNoteIds.contains(noteId);

  List<String> get mcqBranches => _sortedUniqueBranches(
        _mcqs.map((q) => (q.session, q.branch)),
      );

  List<String> get flashcardBranches => _sortedUniqueBranches(
        _flashcards.map((c) => (c.session, c.branch)),
      );

  List<String> get tfBranches => _sortedUniqueBranches(
        _trueFalses.map((t) => (t.session, t.branch)),
      );

  List<String> get noteBranches => _sortedUniqueBranches(
        _studyNotes.map((n) => (n.session, n.branch)),
      );

  List<String> get allBranches => _sortedUniqueBranches([
        ..._mcqs.map((q) => (q.session, q.branch)),
        ..._flashcards.map((c) => (c.session, c.branch)),
        ..._trueFalses.map((t) => (t.session, t.branch)),
        ..._studyNotes.map((n) => (n.session, n.branch)),
      ]);

  List<String> _sortedUniqueBranches(Iterable<(String, String)> pairs) {
    final map = <String, String>{};
    for (final (session, branch) in pairs) {
      map.putIfAbsent(branch, () => session);
    }
    final list = map.keys.toList();
    list.sort((a, b) {
      final sA = map[a] == 'TTBT' ? 0 : 1;
      final sB = map[b] == 'TTBT' ? 0 : 1;
      if (sA != sB) return sA.compareTo(sB);
      return a.compareTo(b);
    });
    return list;
  }

  StudyNote? findNoteFor({required String branch, String? subtopic}) {
    if (subtopic != null && subtopic.trim().isNotEmpty) {
      for (final note in _studyNotes) {
        if (note.branch == branch && note.subtopic == subtopic) {
          return note;
        }
      }
      final needle = subtopic.toLowerCase();
      for (final note in _studyNotes) {
        if (note.branch == branch &&
            (note.subtopic.toLowerCase().contains(needle) ||
                needle.contains(note.subtopic.toLowerCase()))) {
          return note;
        }
      }
    }
    for (final note in _studyNotes) {
      if (note.branch == branch) return note;
    }
    return null;
  }

  int get totalSolvedToday =>
      _mcqAttempts.length + _cardReviews.length + _tfResults.length;

  int get totalStudyItems =>
      _mcqs.length + _flashcards.length + _trueFalses.length;

  int get mcqCorrectCount =>
      _mcqAttempts.values.where((a) => a.isCorrect).length;

  int get mcqWrongCount =>
      _mcqAttempts.values.where((a) => !a.isCorrect).length;

  int get tfCorrectCount => _tfResults.values.where((v) => v).length;

  int get tfWrongCount => _tfResults.values.where((v) => !v).length;

  int get totalQuizAnsweredCount => _mcqAttempts.length + _tfResults.length;

  int get totalQuizCorrectCount => mcqCorrectCount + tfCorrectCount;

  double? get overallQuizAccuracy => totalQuizAnsweredCount == 0
      ? null
      : totalQuizCorrectCount / totalQuizAnsweredCount;

  int get dueFlashcardsCount {
    final now = DateTime.now();
    return _flashcards.where((c) {
      final state = _cardReviews[c.id];
      return state == null || state.isDue(now);
    }).length;
  }

  int get masteredFlashcardsCount =>
      _cardReviews.values.where((r) => r.stabilityDays >= 3.0).length;

  /// Branş ve alt konu bazlı performans (SQL GROUP BY önbelleği), en zayıf alandan sıralı.
  List<BranchPerformance> get branchPerformances =>
      List.unmodifiable(_branchPerformances);

  List<SubtopicPerformance> get subtopicPerformances {
    final list = _branchPerformances.expand((b) => b.subtopics).toList();
    list.sort((a, b) {
      final accCmp = a.accuracy.compareTo(b.accuracy);
      if (accCmp != 0) return accCmp;
      return b.totalCount.compareTo(a.totalCount);
    });
    return list;
  }

  BranchPerformance? get strongestBranch {
    if (_branchPerformances.isEmpty) return null;
    final sorted = List<BranchPerformance>.from(_branchPerformances)
      ..sort((a, b) {
        final accCmp = b.accuracy.compareTo(a.accuracy);
        if (accCmp != 0) return accCmp;
        return b.totalCount.compareTo(a.totalCount);
      });
    return sorted.first;
  }

  BranchPerformance? get weakestBranch {
    if (_branchPerformances.isEmpty) return null;
    return _branchPerformances.first;
  }

  SubtopicPerformance? get weakestSubtopic {
    final list = subtopicPerformances;
    if (list.isEmpty) return null;
    return list.first;
  }

  /// Eleme Kalibrasyonu: 2+ şık eleyerek çözülen sorularda doğruluk oranı
  double? get eliminationAccuracyRate {
    final withElim =
        _mcqAttempts.values.where((a) => a.eliminatedCount >= 2).toList();
    if (withElim.isEmpty) return null;
    final correct = withElim.where((a) => a.isCorrect).length;
    return correct / withElim.length;
  }

  int get eliminationAttemptCount =>
      _mcqAttempts.values.where((a) => a.eliminatedCount >= 2).length;

  Map<ErrorAutopsyType, int> get autopsyDistribution {
    final map = <ErrorAutopsyType, int>{
      for (final t in ErrorAutopsyType.values) t: 0,
    };
    for (final attempt in _mcqAttempts.values) {
      if (attempt.autopsyType != null) {
        map[attempt.autopsyType!] = (map[attempt.autopsyType!] ?? 0) + 1;
      }
    }
    return map;
  }

  List<McqQuestion> get wrongPoolQuestions {
    return _mcqs.where((q) {
      final a = _mcqAttempts[q.id];
      return a != null && !a.isCorrect;
    }).toList();
  }

  Future<void> initialize() async {
    if (_isLoaded) return;

    final db = _db ??= TusDatabase();
    final repo = _repo ??= StudyRepository(db);
    final prefs = await SharedPreferences.getInstance();

    // Sıra zorunlu: önce tohumlama, sonra eski prefs göçü.
    await ContentSeeder(
      db,
      assetLoader: _assetLoader,
      manifestPath: _manifestPath,
      assetDir: _assetDir,
    ).seedIfNeeded();
    await LegacyPrefsMigrator(db).migrateIfNeeded(prefs);

    _mcqs = await repo.loadMcqs();
    _flashcards = await repo.loadFlashcards();
    _trueFalses = await repo.loadTrueFalses();
    _studyNotes = await repo.loadStudyNotes();

    final mcqAttempts = await repo.loadMcqAttempts();
    final cardReviews = await repo.loadCardReviews();
    final tfResults = await repo.loadTfResults();
    final tfTimes = await repo.loadTfTimes();
    final readNoteIds = await repo.loadReadNoteIds();

    _mcqAttempts
      ..clear()
      ..addAll(mcqAttempts);
    _cardReviews
      ..clear()
      ..addAll(cardReviews);
    _tfResults
      ..clear()
      ..addAll(tfResults);
    _tfTimes
      ..clear()
      ..addAll(tfTimes);
    _readNoteIds
      ..clear()
      ..addAll(readNoteIds);

    _isDarkMode = prefs.getBool(_kDarkModeKey) ?? true;
    _bestTfStreak = prefs.getInt(_kBestTfStreakKey) ?? 0;
    _dailyTarget = prefs.getInt(_kDailyTargetKey) ?? 20;

    _branchPerformances = await repo.computeBranchPerformances();
    _isLoaded = true;
    _safeNotify();
  }

  Future<void> toggleDarkMode() async {
    _isDarkMode = !_isDarkMode;
    _safeNotify();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kDarkModeKey, _isDarkMode);
  }

  Future<void> markNoteRead(String noteId) async {
    if (_readNoteIds.contains(noteId)) return;
    _readNoteIds.add(noteId);
    _safeNotify();
    await _repo?.setNoteRead(noteId, true);
    await _refreshAnalyticsAndNotify();
  }

  Future<void> toggleNoteRead(String noteId) async {
    final isNowRead = !_readNoteIds.contains(noteId);
    if (isNowRead) {
      _readNoteIds.add(noteId);
    } else {
      _readNoteIds.remove(noteId);
    }
    _safeNotify();
    await _repo?.setNoteRead(noteId, isNowRead);
    await _refreshAnalyticsAndNotify();
  }

  Future<void> recordMcqAttempt({
    required McqQuestion question,
    required int selectedIndex,
    required int eliminatedCount,
    required int secondsSpent,
  }) async {
    final attempt = McqAttempt(
      questionId: question.id,
      selectedIndex: selectedIndex,
      isCorrect: selectedIndex == question.correctIndex,
      eliminatedCount: eliminatedCount,
      secondsSpent: secondsSpent,
      timestampMs: DateTime.now().millisecondsSinceEpoch,
    );
    _mcqAttempts[question.id] = attempt;
    _safeNotify();
    await _repo?.upsertMcqAttempt(attempt);
    await _refreshAnalyticsAndNotify();
  }

  Future<void> setMcqAutopsy(String questionId, ErrorAutopsyType type) async {
    final existing = _mcqAttempts[questionId];
    if (existing == null) return;
    _mcqAttempts[questionId] = existing.copyWith(autopsyType: type);
    _safeNotify();
    await _repo?.setMcqAutopsy(questionId, type);
    await _refreshAnalyticsAndNotify();
  }

  /// FSRS-esinli stabilite ve aralıklı tekrar zamanlaması
  Future<CardReviewState> rateFlashcard(
    String cardId,
    FsrsRating rating,
  ) async {
    final prev = _cardReviews[cardId];
    final prevStability = prev?.stabilityDays ?? 0.5;
    final prevReps = prev?.reps ?? 0;

    late double nextStability;
    late int nextReps;
    late Duration nextInterval;

    switch (rating) {
      case FsrsRating.again:
        nextStability = max(0.25, prevStability * 0.4);
        nextReps = 0;
        nextInterval = const Duration(minutes: 1);
      case FsrsRating.hard:
        nextStability = max(1.0, prevStability * 1.25);
        nextReps = prevReps + 1;
        nextInterval = Duration(hours: (nextStability * 24).round());
      case FsrsRating.good:
        nextStability = prev == null ? 3.0 : max(3.0, prevStability * 2.2);
        nextReps = prevReps + 1;
        nextInterval = Duration(hours: (nextStability * 24).round());
      case FsrsRating.easy:
        nextStability = prev == null ? 7.0 : max(7.0, prevStability * 3.1);
        nextReps = prevReps + 1;
        nextInterval = Duration(hours: (nextStability * 24).round());
    }

    final updated = CardReviewState(
      cardId: cardId,
      reps: nextReps,
      stabilityDays: double.parse(nextStability.toStringAsFixed(2)),
      lastRating: rating.name,
      dueTimestampMs: DateTime.now().add(nextInterval).millisecondsSinceEpoch,
    );

    _cardReviews[cardId] = updated;
    _safeNotify();
    await _repo?.upsertCardReview(updated);
    await _refreshAnalyticsAndNotify();
    return updated;
  }

  Future<void> recordTrueFalse({
    required String itemId,
    required bool isCorrect,
    required int currentStreak,
    int secondsSpent = 0,
  }) async {
    _tfResults[itemId] = isCorrect;
    if (secondsSpent > 0) {
      _tfTimes[itemId] = secondsSpent;
    }
    final streakUpdated = currentStreak > _bestTfStreak;
    if (streakUpdated) {
      _bestTfStreak = currentStreak;
    }
    _safeNotify();

    await _repo?.upsertTfResult(
      itemId,
      isCorrect,
      secondsSpent > 0 ? secondsSpent : null,
    );
    if (streakUpdated) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(_kBestTfStreakKey, _bestTfStreak);
    }
    await _refreshAnalyticsAndNotify();
  }

  Future<void> resetAllProgress() async {
    _mcqAttempts.clear();
    _cardReviews.clear();
    _tfResults.clear();
    _tfTimes.clear();
    _readNoteIds.clear();
    _bestTfStreak = 0;
    _branchPerformances = const [];
    _safeNotify();

    await _repo?.clearAllProgress();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_kBestTfStreakKey);
    await _refreshAnalyticsAndNotify();
  }

  Future<void> _refreshAnalyticsAndNotify() async {
    final repo = _repo;
    if (repo == null || _isDisposed) return;
    _branchPerformances = await repo.computeBranchPerformances();
    _safeNotify();
  }

  void _safeNotify() {
    if (!_isDisposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _isDisposed = true;
    final db = _db;
    if (_ownsDatabase && db != null) {
      unawaited(db.close());
    }
    super.dispose();
  }
}
