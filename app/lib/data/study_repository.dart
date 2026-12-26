import 'dart:convert';

import 'package:drift/drift.dart';

import '../models/tus_models.dart';
import 'db/tus_database.dart';

class StudyRepository {
  StudyRepository(this._db);

  final TusDatabase _db;

  Future<List<McqQuestion>> loadMcqs() async {
    final rows = await (_db.select(_db.mcqQuestions)
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
        .get();
    return rows.map(_mapMcq).toList();
  }

  Future<List<FlashcardItem>> loadFlashcards() async {
    final rows = await (_db.select(_db.flashcards)
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
        .get();
    return rows.map(_mapFlashcard).toList();
  }

  Future<List<TrueFalseItem>> loadTrueFalses() async {
    final rows = await (_db.select(_db.trueFalseItems)
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
        .get();
    return rows.map(_mapTrueFalse).toList();
  }

  Future<List<StudyNote>> loadStudyNotes() async {
    final rows = await (_db.select(_db.studyNotes)
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
        .get();
    return rows.map(_mapStudyNote).toList();
  }

  Future<Map<String, McqAttempt>> loadMcqAttempts() async {
    final rows = await _db.select(_db.mcqAttempts).get();
    return {
      for (final row in rows)
        row.questionId: McqAttempt(
          questionId: row.questionId,
          selectedIndex: row.selectedIndex,
          isCorrect: row.isCorrect,
          eliminatedCount: row.eliminatedCount,
          secondsSpent: row.secondsSpent,
          timestampMs: row.answeredAt,
          autopsyType: ErrorAutopsyType.fromName(row.autopsyType),
        ),
    };
  }

  Future<Map<String, CardReviewState>> loadCardReviews() async {
    final rows = await _db.select(_db.cardReviews).get();
    return {
      for (final row in rows)
        row.cardId: CardReviewState(
          cardId: row.cardId,
          reps: row.reps,
          stabilityDays: row.stabilityDays,
          lastRating: row.lastRating,
          dueTimestampMs: row.dueAt,
        ),
    };
  }

  Future<Map<String, bool>> loadTfResults() async {
    final rows = await _db.select(_db.tfResults).get();
    return {for (final row in rows) row.itemId: row.isCorrect};
  }

  Future<Map<String, int>> loadTfTimes() async {
    final rows = await (_db.select(_db.tfResults)
          ..where((t) => t.secondsSpent.isNotNull()))
        .get();
    final result = <String, int>{};
    for (final row in rows) {
      final seconds = row.secondsSpent;
      if (seconds != null && seconds > 0) {
        result[row.itemId] = seconds;
      }
    }
    return result;
  }

  Future<Set<String>> loadReadNoteIds() async {
    final rows = await _db.select(_db.readNotes).get();
    return {for (final row in rows) row.noteId};
  }

  Future<void> upsertMcqAttempt(McqAttempt attempt) async {
    await _db.transaction(() async {
      await _db.into(_db.mcqAttempts).insertOnConflictUpdate(
            McqAttemptsCompanion.insert(
              questionId: attempt.questionId,
              selectedIndex: attempt.selectedIndex,
              isCorrect: attempt.isCorrect,
              eliminatedCount: attempt.eliminatedCount,
              secondsSpent: attempt.secondsSpent,
              autopsyType: Value(attempt.autopsyType?.name),
              answeredAt: attempt.timestampMs,
            ),
          );
      await _db.into(_db.mcqAttemptLog).insert(
            McqAttemptLogCompanion.insert(
              questionId: attempt.questionId,
              selectedIndex: attempt.selectedIndex,
              isCorrect: attempt.isCorrect,
              eliminatedCount: attempt.eliminatedCount,
              secondsSpent: attempt.secondsSpent,
              answeredAt: attempt.timestampMs,
            ),
          );
    });
  }

  Future<void> setMcqAutopsy(String questionId, ErrorAutopsyType type) async {
    await (_db.update(_db.mcqAttempts)
          ..where((t) => t.questionId.equals(questionId)))
        .write(McqAttemptsCompanion(autopsyType: Value(type.name)));
  }

  Future<void> upsertCardReview(CardReviewState state) async {
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    await _db.into(_db.cardReviews).insertOnConflictUpdate(
          CardReviewsCompanion.insert(
            cardId: state.cardId,
            reps: state.reps,
            stabilityDays: state.stabilityDays,
            lastRating: state.lastRating,
            dueAt: state.dueTimestampMs,
            reviewedAt: nowMs,
          ),
        );
  }

  Future<void> upsertTfResult(
    String itemId,
    bool isCorrect,
    int? seconds,
  ) async {
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    final hasPositiveTime = seconds != null && seconds > 0;
    await _db.transaction(() async {
      int? effectiveSeconds = hasPositiveTime ? seconds : null;
      if (!hasPositiveTime) {
        final existing = await (_db.select(_db.tfResults)
              ..where((t) => t.itemId.equals(itemId)))
            .getSingleOrNull();
        effectiveSeconds = existing?.secondsSpent;
      }
      await _db.into(_db.tfResults).insertOnConflictUpdate(
            TfResultsCompanion.insert(
              itemId: itemId,
              isCorrect: isCorrect,
              secondsSpent: Value(effectiveSeconds),
              answeredAt: nowMs,
            ),
          );
    });
  }

  Future<void> setNoteRead(String noteId, bool read) async {
    if (read) {
      await _db.into(_db.readNotes).insertOnConflictUpdate(
            ReadNotesCompanion.insert(
              noteId: noteId,
              readAt: DateTime.now().millisecondsSinceEpoch,
            ),
          );
    } else {
      await (_db.delete(_db.readNotes)..where((t) => t.noteId.equals(noteId)))
          .go();
    }
  }

  Future<void> clearAllProgress() async {
    await _db.transaction(() async {
      await _db.delete(_db.mcqAttempts).go();
      await _db.delete(_db.mcqAttemptLog).go();
      await _db.delete(_db.cardReviews).go();
      await _db.delete(_db.tfResults).go();
      await _db.delete(_db.readNotes).go();
    });
  }

  /// Branş ve alt konu bazlı performans analizi (SQL GROUP BY).
  /// Ortalama süre, MCQ ve D/Y süreli kayıtlarının birleşik ortalamasıdır.
  Future<List<BranchPerformance>> computeBranchPerformances() async {
    final mcqBranchRows = await _db.customSelect(
      '''
      SELECT
        q.branch AS branch,
        MIN(q.session) AS session,
        SUM(CASE WHEN a.is_correct = 1 THEN 1 ELSE 0 END) AS correct_count,
        SUM(CASE WHEN a.is_correct = 0 THEN 1 ELSE 0 END) AS wrong_count,
        SUM(CASE WHEN a.seconds_spent > 0 THEN a.seconds_spent ELSE 0 END) AS timed_sum,
        SUM(CASE WHEN a.seconds_spent > 0 THEN 1 ELSE 0 END) AS timed_count
      FROM mcq_attempts a
      INNER JOIN mcq_questions q ON q.id = a.question_id
      GROUP BY q.branch
      ''',
    ).get();

    final tfBranchRows = await _db.customSelect(
      '''
      SELECT
        t.branch AS branch,
        MIN(t.session) AS session,
        SUM(CASE WHEN r.is_correct = 1 THEN 1 ELSE 0 END) AS correct_count,
        SUM(CASE WHEN r.is_correct = 0 THEN 1 ELSE 0 END) AS wrong_count,
        SUM(CASE WHEN r.seconds_spent IS NOT NULL AND r.seconds_spent > 0 THEN r.seconds_spent ELSE 0 END) AS timed_sum,
        SUM(CASE WHEN r.seconds_spent IS NOT NULL AND r.seconds_spent > 0 THEN 1 ELSE 0 END) AS timed_count
      FROM tf_results r
      INNER JOIN true_false_items t ON t.id = r.item_id
      GROUP BY t.branch
      ''',
    ).get();

    final subtopicRows = await _db.customSelect(
      '''
      SELECT
        q.branch AS branch,
        q.subtopic AS subtopic,
        SUM(CASE WHEN a.is_correct = 1 THEN 1 ELSE 0 END) AS correct_count,
        SUM(CASE WHEN a.is_correct = 0 THEN 1 ELSE 0 END) AS wrong_count,
        SUM(CASE WHEN a.seconds_spent > 0 THEN a.seconds_spent ELSE 0 END) AS timed_sum,
        SUM(CASE WHEN a.seconds_spent > 0 THEN 1 ELSE 0 END) AS timed_count
      FROM mcq_attempts a
      INNER JOIN mcq_questions q ON q.id = a.question_id
      GROUP BY q.branch, q.subtopic
      ''',
    ).get();

    final accum = <String, _BranchSqlAccum>{};

    for (final row in mcqBranchRows) {
      final branch = row.read<String>('branch');
      final session = row.read<String>('session');
      final b = accum.putIfAbsent(branch, () => _BranchSqlAccum(session));
      b.mcqCorrect += row.readNullable<int>('correct_count') ?? 0;
      b.mcqWrong += row.readNullable<int>('wrong_count') ?? 0;
      b.timedSum += row.readNullable<int>('timed_sum') ?? 0;
      b.timedCount += row.readNullable<int>('timed_count') ?? 0;
    }

    for (final row in tfBranchRows) {
      final branch = row.read<String>('branch');
      final session = row.read<String>('session');
      final b = accum.putIfAbsent(branch, () => _BranchSqlAccum(session));
      b.tfCorrect += row.readNullable<int>('correct_count') ?? 0;
      b.tfWrong += row.readNullable<int>('wrong_count') ?? 0;
      b.timedSum += row.readNullable<int>('timed_sum') ?? 0;
      b.timedCount += row.readNullable<int>('timed_count') ?? 0;
    }

    for (final row in subtopicRows) {
      final branch = row.read<String>('branch');
      final b = accum[branch];
      if (b == null) continue;
      final timedSum = row.readNullable<int>('timed_sum') ?? 0;
      final timedCount = row.readNullable<int>('timed_count') ?? 0;
      b.subtopics.add(
        SubtopicPerformance(
          branch: branch,
          subtopic: row.read<String>('subtopic'),
          correctCount: row.readNullable<int>('correct_count') ?? 0,
          wrongCount: row.readNullable<int>('wrong_count') ?? 0,
          avgSeconds: timedCount == 0 ? null : timedSum / timedCount,
        ),
      );
    }

    final result = <BranchPerformance>[];
    accum.forEach((branch, data) {
      data.subtopics.sort((a, b) {
        final accCmp = a.accuracy.compareTo(b.accuracy);
        if (accCmp != 0) return accCmp;
        return b.totalCount.compareTo(a.totalCount);
      });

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
          avgSeconds:
              data.timedCount == 0 ? null : data.timedSum / data.timedCount,
          subtopics: data.subtopics,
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

  McqQuestion _mapMcq(McqQuestionRow row) {
    return McqQuestion(
      id: row.id,
      session: row.session,
      branch: row.branch,
      subtopic: row.subtopic,
      difficulty: row.difficulty,
      isVignette: row.isVignette,
      hasNegativeStem: row.hasNegativeStem,
      frequencyTag: row.frequencyTag,
      stem: row.stem,
      options: List<String>.from(jsonDecode(row.optionsJson) as List),
      correctIndex: row.correctIndex,
      optionExplanations:
          List<String>.from(jsonDecode(row.optionExplanationsJson) as List),
      trapNote: row.trapNote,
      bridgeNote: row.bridgeNote,
      reference: row.reference,
    );
  }

  FlashcardItem _mapFlashcard(FlashcardRow row) {
    return FlashcardItem(
      id: row.id,
      session: row.session,
      branch: row.branch,
      category: row.category,
      frequencyTag: row.frequencyTag,
      front: row.front,
      back: row.back,
      comparisonTip: row.comparisonTip,
      reference: row.reference,
    );
  }

  TrueFalseItem _mapTrueFalse(TrueFalseItemRow row) {
    return TrueFalseItem(
      id: row.id,
      session: row.session,
      branch: row.branch,
      statement: row.statement,
      isTrue: row.isTrue,
      explanation: row.explanation,
      reference: row.reference,
    );
  }

  StudyNote _mapStudyNote(StudyNoteRow row) {
    final rawConfusions = jsonDecode(row.confusionsJson) as List;
    return StudyNote(
      id: row.id,
      session: row.session,
      branch: row.branch,
      subtopic: row.subtopic,
      title: row.title,
      readingMinutes: row.readingMinutes,
      frequencyTag: row.frequencyTag,
      summaryLead: row.summaryLead,
      keyPoints: List<String>.from(jsonDecode(row.keyPointsJson) as List),
      confusions: rawConfusions
          .map((e) => NoteConfusion.fromJson(e as Map<String, dynamic>))
          .toList(),
      trapNote: row.trapNote,
      bridgeNote: row.bridgeNote,
      reference: row.reference,
    );
  }
}

class _BranchSqlAccum {
  _BranchSqlAccum(this.session);

  final String session;
  int mcqCorrect = 0;
  int mcqWrong = 0;
  int tfCorrect = 0;
  int tfWrong = 0;
  int timedSum = 0;
  int timedCount = 0;
  final List<SubtopicPerformance> subtopics = [];
}
