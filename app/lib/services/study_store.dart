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

  final Map<String, McqAttempt> _mcqAttempts = {};
  final Map<String, CardReviewState> _cardReviews = {};
  final Map<String, bool> _tfResults = {}; // itemId -> isCorrect

  bool get isLoaded => _isLoaded;
  bool get isDarkMode => _isDarkMode;
  int get bestTfStreak => _bestTfStreak;
  int get dailyTarget => _dailyTarget;

  List<McqQuestion> get mcqs => _mcqs;
  List<FlashcardItem> get flashcards => _flashcards;
  List<TrueFalseItem> get trueFalses => _trueFalses;

  Map<String, McqAttempt> get mcqAttempts => Map.unmodifiable(_mcqAttempts);
  Map<String, CardReviewState> get cardReviews => Map.unmodifiable(_cardReviews);
  Map<String, bool> get tfResults => Map.unmodifiable(_tfResults);

  int get totalSolvedToday =>
      _mcqAttempts.length + _cardReviews.length + _tfResults.length;

  int get mcqCorrectCount =>
      _mcqAttempts.values.where((a) => a.isCorrect).length;

  int get mcqWrongCount =>
      _mcqAttempts.values.where((a) => !a.isCorrect).length;

  int get tfCorrectCount => _tfResults.values.where((v) => v).length;

  int get dueFlashcardsCount {
    final now = DateTime.now();
    return _flashcards.where((c) {
      final state = _cardReviews[c.id];
      return state == null || state.isDue(now);
    }).length;
  }

  int get masteredFlashcardsCount =>
      _cardReviews.values.where((r) => r.stabilityDays >= 3.0).length;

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
      SharedPreferences.getInstance(),
    ]);

    final mcqJson = jsonDecode(results[0] as String) as List<dynamic>;
    final fcJson = jsonDecode(results[1] as String) as List<dynamic>;
    final tfJson = jsonDecode(results[2] as String) as List<dynamic>;
    final prefs = results[3] as SharedPreferences;

    _mcqs = mcqJson
        .map((e) => McqQuestion.fromJson(e as Map<String, dynamic>))
        .toList();
    _flashcards = fcJson
        .map((e) => FlashcardItem.fromJson(e as Map<String, dynamic>))
        .toList();
    _trueFalses = tfJson
        .map((e) => TrueFalseItem.fromJson(e as Map<String, dynamic>))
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

    _isLoaded = true;
    notifyListeners();
  }

  Future<void> toggleDarkMode() async {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kDarkModeKey, _isDarkMode);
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
  }) async {
    _tfResults[itemId] = isCorrect;
    if (currentStreak > _bestTfStreak) {
      _bestTfStreak = currentStreak;
    }
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kTfResultsKey, jsonEncode(_tfResults));
    await prefs.setInt(_kBestTfStreakKey, _bestTfStreak);
  }

  Future<void> resetAllProgress() async {
    _mcqAttempts.clear();
    _cardReviews.clear();
    _tfResults.clear();
    _bestTfStreak = 0;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_kMcqAttemptsKey);
    await prefs.remove(_kCardReviewsKey);
    await prefs.remove(_kTfResultsKey);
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
