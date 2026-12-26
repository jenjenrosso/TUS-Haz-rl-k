enum ErrorAutopsyType {
  bilgi('Bilgi / Unutma', 'Konuyu tekrar et ve FSRS kuyruğuna ekle'),
  dikkat('Dikkat / Olumsuz Kök', 'Kök ve çeldirici ifadelerini işaretle'),
  yorum('Yorum / Vaka', 'Benzer klinik senaryolarla pratik yap'),
  sure('Süre Baskısı', '81 sn tempo sınırında 2. tur stratejisi uygula');

  const ErrorAutopsyType(this.label, this.advice);
  final String label;
  final String advice;

  static ErrorAutopsyType? fromName(String? name) {
    if (name == null) return null;
    for (final v in values) {
      if (v.name == name) return v;
    }
    return null;
  }
}

enum FsrsRating {
  again('Tekrar', '1 dk', 0),
  hard('Zor', '1 gün', 1),
  good('İyi', '3 gün', 3),
  easy('Kolay', '7 gün', 7);

  const FsrsRating(this.label, this.hint, this.baseDays);
  final String label;
  final String hint;
  final int baseDays;
}

class McqQuestion {
  const McqQuestion({
    required this.id,
    required this.session,
    required this.branch,
    required this.subtopic,
    required this.difficulty,
    required this.isVignette,
    required this.hasNegativeStem,
    required this.frequencyTag,
    required this.stem,
    required this.options,
    required this.correctIndex,
    required this.optionExplanations,
    required this.trapNote,
    required this.bridgeNote,
    required this.reference,
  });

  final String id;
  final String session; // TTBT or KTBT
  final String branch;
  final String subtopic;
  final int difficulty; // 1..3
  final bool isVignette;
  final bool hasNegativeStem;
  final String frequencyTag;
  final String stem;
  final List<String> options;
  final int correctIndex;
  final List<String> optionExplanations;
  final String trapNote;
  final String bridgeNote;
  final String reference;

  String get difficultyLabel => switch (difficulty) {
        1 => 'Kolay',
        2 => 'Orta',
        _ => 'Zor',
      };

  factory McqQuestion.fromJson(Map<String, dynamic> json) {
    return McqQuestion(
      id: json['id'] as String,
      session: json['session'] as String,
      branch: json['branch'] as String,
      subtopic: json['subtopic'] as String,
      difficulty: (json['difficulty'] as num).toInt(),
      isVignette: json['isVignette'] as bool,
      hasNegativeStem: json['hasNegativeStem'] as bool,
      frequencyTag: json['frequencyTag'] as String,
      stem: json['stem'] as String,
      options: List<String>.from(json['options'] as List),
      correctIndex: (json['correctIndex'] as num).toInt(),
      optionExplanations: List<String>.from(json['optionExplanations'] as List),
      trapNote: json['trapNote'] as String,
      bridgeNote: json['bridgeNote'] as String,
      reference: json['reference'] as String,
    );
  }
}

class FlashcardItem {
  const FlashcardItem({
    required this.id,
    required this.session,
    required this.branch,
    required this.category,
    required this.frequencyTag,
    required this.front,
    required this.back,
    required this.comparisonTip,
    required this.reference,
  });

  final String id;
  final String session;
  final String branch;
  final String category;
  final String frequencyTag;
  final String front;
  final String back;
  final String comparisonTip;
  final String reference;

  factory FlashcardItem.fromJson(Map<String, dynamic> json) {
    return FlashcardItem(
      id: json['id'] as String,
      session: json['session'] as String,
      branch: json['branch'] as String,
      category: json['category'] as String,
      frequencyTag: json['frequencyTag'] as String,
      front: json['front'] as String,
      back: json['back'] as String,
      comparisonTip: json['comparisonTip'] as String,
      reference: json['reference'] as String,
    );
  }
}

class TrueFalseItem {
  const TrueFalseItem({
    required this.id,
    required this.session,
    required this.branch,
    required this.statement,
    required this.isTrue,
    required this.explanation,
    required this.reference,
  });

  final String id;
  final String session;
  final String branch;
  final String statement;
  final bool isTrue;
  final String explanation;
  final String reference;

  factory TrueFalseItem.fromJson(Map<String, dynamic> json) {
    return TrueFalseItem(
      id: json['id'] as String,
      session: json['session'] as String,
      branch: json['branch'] as String,
      statement: json['statement'] as String,
      isTrue: json['isTrue'] as bool,
      explanation: json['explanation'] as String,
      reference: json['reference'] as String,
    );
  }
}

class McqAttempt {
  const McqAttempt({
    required this.questionId,
    required this.selectedIndex,
    required this.isCorrect,
    required this.eliminatedCount,
    required this.secondsSpent,
    required this.timestampMs,
    this.autopsyType,
  });

  final String questionId;
  final int selectedIndex;
  final bool isCorrect;
  final int eliminatedCount;
  final int secondsSpent;
  final int timestampMs;
  final ErrorAutopsyType? autopsyType;

  McqAttempt copyWith({ErrorAutopsyType? autopsyType}) {
    return McqAttempt(
      questionId: questionId,
      selectedIndex: selectedIndex,
      isCorrect: isCorrect,
      eliminatedCount: eliminatedCount,
      secondsSpent: secondsSpent,
      timestampMs: timestampMs,
      autopsyType: autopsyType ?? this.autopsyType,
    );
  }

  Map<String, dynamic> toJson() => {
        'questionId': questionId,
        'selectedIndex': selectedIndex,
        'isCorrect': isCorrect,
        'eliminatedCount': eliminatedCount,
        'secondsSpent': secondsSpent,
        'timestampMs': timestampMs,
        'autopsyType': autopsyType?.name,
      };

  factory McqAttempt.fromJson(Map<String, dynamic> json) {
    return McqAttempt(
      questionId: json['questionId'] as String,
      selectedIndex: (json['selectedIndex'] as num).toInt(),
      isCorrect: json['isCorrect'] as bool,
      eliminatedCount: (json['eliminatedCount'] as num?)?.toInt() ?? 0,
      secondsSpent: (json['secondsSpent'] as num?)?.toInt() ?? 0,
      timestampMs: (json['timestampMs'] as num?)?.toInt() ?? 0,
      autopsyType: ErrorAutopsyType.fromName(json['autopsyType'] as String?),
    );
  }
}

class CardReviewState {
  const CardReviewState({
    required this.cardId,
    required this.reps,
    required this.stabilityDays,
    required this.lastRating,
    required this.dueTimestampMs,
  });

  final String cardId;
  final int reps;
  final double stabilityDays;
  final String lastRating;
  final int dueTimestampMs;

  bool isDue(DateTime now) => now.millisecondsSinceEpoch >= dueTimestampMs;

  Map<String, dynamic> toJson() => {
        'cardId': cardId,
        'reps': reps,
        'stabilityDays': stabilityDays,
        'lastRating': lastRating,
        'dueTimestampMs': dueTimestampMs,
      };

  factory CardReviewState.fromJson(Map<String, dynamic> json) {
    return CardReviewState(
      cardId: json['cardId'] as String,
      reps: (json['reps'] as num).toInt(),
      stabilityDays: (json['stabilityDays'] as num).toDouble(),
      lastRating: json['lastRating'] as String,
      dueTimestampMs: (json['dueTimestampMs'] as num).toInt(),
    );
  }
}

class TusScoreResult {
  const TusScoreResult({
    required this.ttbtNet,
    required this.ktbtNet,
    required this.kScore,
    required this.tScore,
    required this.estimatedRank,
    required this.passedThreshold,
    required this.unlockedBand,
  });

  final double ttbtNet;
  final double ktbtNet;
  final double kScore;
  final double tScore;
  final int estimatedRank;
  final bool passedThreshold;
  final String unlockedBand;
}

class NoteConfusion {
  const NoteConfusion({
    required this.title,
    required this.left,
    required this.right,
  });

  final String title;
  final String left;
  final String right;

  factory NoteConfusion.fromJson(Map<String, dynamic> json) {
    return NoteConfusion(
      title: json['title'] as String,
      left: json['left'] as String,
      right: json['right'] as String,
    );
  }
}

class StudyNote {
  const StudyNote({
    required this.id,
    required this.session,
    required this.branch,
    required this.subtopic,
    required this.title,
    required this.readingMinutes,
    required this.frequencyTag,
    required this.summaryLead,
    required this.keyPoints,
    required this.confusions,
    required this.trapNote,
    required this.bridgeNote,
    required this.reference,
  });

  final String id;
  final String session; // TTBT or KTBT
  final String branch;
  final String subtopic;
  final String title;
  final int readingMinutes;
  final String frequencyTag;
  final String summaryLead;
  final List<String> keyPoints;
  final List<NoteConfusion> confusions;
  final String trapNote;
  final String bridgeNote;
  final String reference;

  factory StudyNote.fromJson(Map<String, dynamic> json) {
    return StudyNote(
      id: json['id'] as String,
      session: json['session'] as String,
      branch: json['branch'] as String,
      subtopic: json['subtopic'] as String,
      title: json['title'] as String,
      readingMinutes: (json['readingMinutes'] as num?)?.toInt() ?? 2,
      frequencyTag: json['frequencyTag'] as String,
      summaryLead: json['summaryLead'] as String,
      keyPoints: List<String>.from(json['keyPoints'] as List),
      confusions: (json['confusions'] as List)
          .map((e) => NoteConfusion.fromJson(e as Map<String, dynamic>))
          .toList(),
      trapNote: json['trapNote'] as String,
      bridgeNote: (json['bridgeNote'] as String?) ?? '',
      reference: json['reference'] as String,
    );
  }
}

enum PerformanceTier {
  strong('Güçlü'),
  developing('Gelişmeli'),
  weak('Kritik Zayıf');

  const PerformanceTier(this.label);
  final String label;

  static PerformanceTier fromAccuracy(double accuracy) {
    if (accuracy >= 0.75) return PerformanceTier.strong;
    if (accuracy >= 0.50) return PerformanceTier.developing;
    return PerformanceTier.weak;
  }
}

class SubtopicPerformance {
  const SubtopicPerformance({
    required this.branch,
    required this.subtopic,
    required this.correctCount,
    required this.wrongCount,
    required this.avgSeconds,
  });

  final String branch;
  final String subtopic;
  final int correctCount;
  final int wrongCount;
  final double? avgSeconds;

  int get totalCount => correctCount + wrongCount;
  double get accuracy => totalCount == 0 ? 0.0 : correctCount / totalCount;
  int get accuracyPercent => (accuracy * 100).round();
  PerformanceTier get tier => PerformanceTier.fromAccuracy(accuracy);
  bool get isWeak => accuracy < 0.75;
}

class BranchPerformance {
  const BranchPerformance({
    required this.session,
    required this.branch,
    required this.correctCount,
    required this.wrongCount,
    required this.mcqCorrectCount,
    required this.mcqWrongCount,
    required this.tfCorrectCount,
    required this.tfWrongCount,
    required this.avgSeconds,
    required this.subtopics,
  });

  final String session;
  final String branch;
  final int correctCount;
  final int wrongCount;
  final int mcqCorrectCount;
  final int mcqWrongCount;
  final int tfCorrectCount;
  final int tfWrongCount;
  final double? avgSeconds;
  final List<SubtopicPerformance> subtopics;

  int get totalCount => correctCount + wrongCount;
  int get mcqTotalCount => mcqCorrectCount + mcqWrongCount;
  int get tfTotalCount => tfCorrectCount + tfWrongCount;
  double get accuracy => totalCount == 0 ? 0.0 : correctCount / totalCount;
  int get accuracyPercent => (accuracy * 100).round();
  PerformanceTier get tier => PerformanceTier.fromAccuracy(accuracy);
  bool get isWeak => accuracy < 0.75;
}

