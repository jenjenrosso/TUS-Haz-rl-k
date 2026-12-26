import 'dart:convert';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/tus_models.dart';

class StudyStore extends ChangeNotifier {
  static const _kMcqAttemptsKey = 'tus_pro_mcq_attempts_v1';
  static const _kCardReviewsKey = 'tus_pro_card_reviews_v1';
  static const _kTfResultsKey = 'tus_pro_tf_results_v1';
  static const _kTfTimesKey = 'tus_pro_tf_times_v1';
  static const _kReadNotesKey = 'tus_pro_read_notes_v1';
  static const _kDarkModeKey = 'tus_pro_dark_mode_v1';
  static const _kBestTfStreakKey = 'tus_pro_tf_best_streak_v1';
  static const _kDailyTargetKey = 'tus_pro_daily_target_v1';

  bool _isLoaded = false;
  bool _isDarkMode = true;
  int _bestTfStreak = 0;
  int _dailyTarget = 20;

  List<McqQuestion> _mcqs = const [];
  List<FlashcardItem> _flashcards = const [];
  List<TrueFalseItem> _trueFalses = const [];
  List<StudyNote> _studyNotes = const [];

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
  Map<String, CardReviewState> get cardReviews => Map.unmodifiable(_cardReviews);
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

  /// Branş ve alt konu bazlı performans (MCQ + D/Y toplamı), en zayıf alandan sıralı.
  List<BranchPerformance> get branchPerformances {
    final mcqById = {for (final q in _mcqs) q.id: q};
    final tfById = {for (final t in _trueFalses) t.id: t};

    final accum = <String, _BranchAccum>{};

    _mcqAttempts.forEach((qId, attempt) {
      final q = mcqById[qId];
      if (q == null) return;
      final b = accum.putIfAbsent(q.branch, () => _BranchAccum(q.session));
      if (attempt.isCorrect) {
        b.mcqCorrect++;
      } else {
        b.mcqWrong++;
      }
      if (attempt.secondsSpent > 0) {
        b.timedSeconds.add(attempt.secondsSpent);
      }

      final sub = b.subtopics.putIfAbsent(q.subtopic, _SubtopicAccum.new);
      if (attempt.isCorrect) {
        sub.correct++;
      } else {
        sub.wrong++;
      }
      if (attempt.secondsSpent > 0) {
        sub.timedSeconds.add(attempt.secondsSpent);
      }
    });

    _tfResults.forEach((tfId, isCorrect) {
      final item = tfById[tfId];
      if (item == null) return;
      final b = accum.putIfAbsent(item.branch, () => _BranchAccum(item.session));
      if (isCorrect) {
        b.tfCorrect++;
      } else {
        b.tfWrong++;
      }
      final secs = _tfTimes[tfId];
      if (secs != null && secs > 0) {
        b.timedSeconds.add(secs);
      }
    });

    final result = <BranchPerformance>[];
    accum.forEach((branch, data) {
      final subtopics = data.subtopics.entries.map((entry) {
        final s = entry.value;
        final avg = s.timedSeconds.isEmpty
            ? null
            : s.timedSeconds.reduce((a, b) => a + b) / s.timedSeconds.length;
        return SubtopicPerformance(
          branch: branch,
          subtopic: entry.key,
          correctCount: s.correct,
          wrongCount: s.wrong,
          avgSeconds: avg,
        );
      }).toList()
        ..sort((a, b) {
          final accCmp = a.accuracy.compareTo(b.accuracy);
          if (accCmp != 0) return accCmp;
          return b.totalCount.compareTo(a.totalCount);
        });

      final avgSeconds = data.timedSeconds.isEmpty
          ? null
          : data.timedSeconds.reduce((a, b) => a + b) /
              data.timedSeconds.length;

      result.add(
        BranchPerformance(
          session: data.session,
          branch: branch,
          correctCount: data.mcqCorrect + data.tfCorrect,
          wrongCount: data.mcqWrong + data.tfWrong,
          mcqCorrectCount: data.mcqCorrect,
          mcqWrongCount: data.mcqWrong,
          tfCorrectCount: data.tfCorrect,
          tfWrongCount: data.tfWrong,
          avgSeconds: avgSeconds,
          subtopics: subtopics,
        ),
      );
    });

    result.sort((a, b) {
      final accCmp = a.accuracy.compareTo(b.accuracy);
      if (accCmp != 0) return accCmp;
      final totalCmp = b.totalCount.compareTo(a.totalCount);
      if (totalCmp != 0) return totalCmp;
      return a.branch.compareTo(b.branch);
    });
    return result;
  }

  List<SubtopicPerformance> get subtopicPerformances {
    final list = branchPerformances.expand((b) => b.subtopics).toList();
    list.sort((a, b) {
      final accCmp = a.accuracy.compareTo(b.accuracy);
      if (accCmp != 0) return accCmp;
      return b.totalCount.compareTo(a.totalCount);
    });
    return list;
  }

  BranchPerformance? get strongestBranch {
    final list = branchPerformances;
    if (list.isEmpty) return null;
    final sorted = List<BranchPerformance>.from(list)
      ..sort((a, b) {
        final accCmp = b.accuracy.compareTo(a.accuracy);
        if (accCmp != 0) return accCmp;
        return b.totalCount.compareTo(a.totalCount);
      });
    return sorted.first;
  }

  BranchPerformance? get weakestBranch {
    final list = branchPerformances;
    if (list.isEmpty) return null;
    return list.first;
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

    final results = await Future.wait([
      rootBundle.loadString('assets/data/mcq_questions.json'),
      rootBundle.loadString('assets/data/flashcards.json'),
      rootBundle.loadString('assets/data/true_false.json'),
      rootBundle.loadString('assets/data/study_notes.json'),
      SharedPreferences.getInstance(),
    ]);

    final mcqJson = jsonDecode(results[0] as String) as List<dynamic>;
    final fcJson = jsonDecode(results[1] as String) as List<dynamic>;
    final tfJson = jsonDecode(results[2] as String) as List<dynamic>;
    final notesJson = jsonDecode(results[3] as String) as List<dynamic>;
    final prefs = results[4] as SharedPreferences;

    _mcqs = mcqJson
        .map((e) => McqQuestion.fromJson(e as Map<String, dynamic>))
        .toList();
    _flashcards = fcJson
        .map((e) => FlashcardItem.fromJson(e as Map<String, dynamic>))
        .toList();
    _trueFalses = tfJson
        .map((e) => TrueFalseItem.fromJson(e as Map<String, dynamic>))
        .toList();
    _studyNotes = notesJson
        .map((e) => StudyNote.fromJson(e as Map<String, dynamic>))
        .toList();

    _isDarkMode = prefs.getBool(_kDarkModeKey) ?? true;
    _bestTfStreak = prefs.getInt(_kBestTfStreakKey) ?? 0;
    _dailyTarget = prefs.getInt(_kDailyTargetKey) ?? 20;

    final mcqRaw = prefs.getString(_kMcqAttemptsKey);
    if (mcqRaw != null && mcqRaw.isNotEmpty) {
      final decoded = jsonDecode(mcqRaw) as Map<String, dynamic>;
      decoded.forEach((key, value) {
        _mcqAttempts[key] =
            McqAttempt.fromJson(value as Map<String, dynamic>);
      });
    }

    final fcRaw = prefs.getString(_kCardReviewsKey);
    if (fcRaw != null && fcRaw.isNotEmpty) {
      final decoded = jsonDecode(fcRaw) as Map<String, dynamic>;
      decoded.forEach((key, value) {
        _cardReviews[key] =
            CardReviewState.fromJson(value as Map<String, dynamic>);
      });
    }

    final tfRaw = prefs.getString(_kTfResultsKey);
    if (tfRaw != null && tfRaw.isNotEmpty) {
      final decoded = jsonDecode(tfRaw) as Map<String, dynamic>;
      decoded.forEach((key, value) {
        _tfResults[key] = value as bool;
      });
    }

    final tfTimesRaw = prefs.getString(_kTfTimesKey);
    if (tfTimesRaw != null && tfTimesRaw.isNotEmpty) {
      final decoded = jsonDecode(tfTimesRaw) as Map<String, dynamic>;
      decoded.forEach((key, value) {
        _tfTimes[key] = (value as num).toInt();
      });
    }

    final readRaw = prefs.getStringList(_kReadNotesKey);
    if (readRaw != null) {
      _readNoteIds
        ..clear()
        ..addAll(readRaw);
    }

    _isLoaded = true;
    notifyListeners();
  }

  Future<void> toggleDarkMode() async {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kDarkModeKey, _isDarkMode);
  }

  Future<void> markNoteRead(String noteId) async {
    if (_readNoteIds.contains(noteId)) return;
    _readNoteIds.add(noteId);
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_kReadNotesKey, _readNoteIds.toList());
  }

  Future<void> toggleNoteRead(String noteId) async {
    if (_readNoteIds.contains(noteId)) {
      _readNoteIds.remove(noteId);
    } else {
      _readNoteIds.add(noteId);
    }
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_kReadNotesKey, _readNoteIds.toList());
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
    notifyListeners();
    await _persistMcqAttempts();
  }

  Future<void> setMcqAutopsy(String questionId, ErrorAutopsyType type) async {
    final existing = _mcqAttempts[questionId];
    if (existing == null) return;
    _mcqAttempts[questionId] = existing.copyWith(autopsyType: type);
    notifyListeners();
    await _persistMcqAttempts();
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
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(
      _cardReviews.map((k, v) => MapEntry(k, v.toJson())),
    );
    await prefs.setString(_kCardReviewsKey, encoded);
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
    if (currentStreak > _bestTfStreak) {
      _bestTfStreak = currentStreak;
    }
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kTfResultsKey, jsonEncode(_tfResults));
    await prefs.setString(_kTfTimesKey, jsonEncode(_tfTimes));
    await prefs.setInt(_kBestTfStreakKey, _bestTfStreak);
  }

  Future<void> resetAllProgress() async {
    _mcqAttempts.clear();
    _cardReviews.clear();
    _tfResults.clear();
    _tfTimes.clear();
    _readNoteIds.clear();
    _bestTfStreak = 0;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_kMcqAttemptsKey);
    await prefs.remove(_kCardReviewsKey);
    await prefs.remove(_kTfResultsKey);
    await prefs.remove(_kTfTimesKey);
    await prefs.remove(_kReadNotesKey);
    await prefs.remove(_kBestTfStreakKey);
  }

  Future<void> _persistMcqAttempts() async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(
      _mcqAttempts.map((k, v) => MapEntry(k, v.toJson())),
    );
    await prefs.setString(_kMcqAttemptsKey, encoded);
  }
}

class _BranchAccum {
  _BranchAccum(this.session);

  final String session;
  int mcqCorrect = 0;
  int mcqWrong = 0;
  int tfCorrect = 0;
  int tfWrong = 0;
  final List<int> timedSeconds = [];
  final Map<String, _SubtopicAccum> subtopics = {};
}

class _SubtopicAccum {
  int correct = 0;
  int wrong = 0;
  final List<int> timedSeconds = [];
}

