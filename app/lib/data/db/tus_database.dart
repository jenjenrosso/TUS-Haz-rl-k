import 'package:drift/drift.dart';

import 'connection.dart';

part 'tus_database.g.dart';

// ---------------------------------------------------------------------------
// İçerik Tabloları (Asset JSON dosyalarından sürümlü olarak tohumlanır)
// ---------------------------------------------------------------------------

@DataClassName('ContentMetaRow')
class ContentMeta extends Table {
  @override
  String get tableName => 'content_meta';

  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column<Object>> get primaryKey => {key};
}

@DataClassName('McqQuestionRow')
@TableIndex(name: 'idx_mcq_branch', columns: {#branch})
@TableIndex(name: 'idx_mcq_session_branch', columns: {#session, #branch})
@TableIndex(name: 'idx_mcq_branch_subtopic', columns: {#branch, #subtopic})
class McqQuestions extends Table {
  @override
  String get tableName => 'mcq_questions';

  TextColumn get id => text()();
  TextColumn get session => text()();
  TextColumn get branch => text()();
  TextColumn get subtopic => text()();
  IntColumn get difficulty => integer()();
  BoolColumn get isVignette => boolean()();
  BoolColumn get hasNegativeStem => boolean()();
  TextColumn get frequencyTag => text()();
  TextColumn get stem => text()();
  TextColumn get optionsJson => text()();
  IntColumn get correctIndex => integer()();
  TextColumn get optionExplanationsJson => text()();
  TextColumn get trapNote => text()();
  TextColumn get bridgeNote => text()();
  TextColumn get reference => text()();
  IntColumn get sortOrder => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('FlashcardRow')
@TableIndex(name: 'idx_flashcards_branch', columns: {#branch})
@TableIndex(name: 'idx_flashcards_session_branch', columns: {#session, #branch})
class Flashcards extends Table {
  @override
  String get tableName => 'flashcards';

  TextColumn get id => text()();
  TextColumn get session => text()();
  TextColumn get branch => text()();
  TextColumn get category => text()();
  TextColumn get frequencyTag => text()();
  TextColumn get front => text()();
  TextColumn get back => text()();
  TextColumn get comparisonTip => text()();
  TextColumn get reference => text()();
  IntColumn get sortOrder => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('TrueFalseItemRow')
@TableIndex(name: 'idx_tf_branch', columns: {#branch})
class TrueFalseItems extends Table {
  @override
  String get tableName => 'true_false_items';

  TextColumn get id => text()();
  TextColumn get session => text()();
  TextColumn get branch => text()();
  TextColumn get subtopic => text().nullable()();
  TextColumn get statement => text()();
  BoolColumn get isTrue => boolean()();
  TextColumn get explanation => text()();
  TextColumn get reference => text()();
  IntColumn get sortOrder => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('StudyNoteRow')
@TableIndex(name: 'idx_notes_branch', columns: {#branch})
@TableIndex(name: 'idx_notes_branch_subtopic', columns: {#branch, #subtopic})
class StudyNotes extends Table {
  @override
  String get tableName => 'study_notes';

  TextColumn get id => text()();
  TextColumn get session => text()();
  TextColumn get branch => text()();
  TextColumn get subtopic => text()();
  TextColumn get title => text()();
  IntColumn get readingMinutes => integer()();
  TextColumn get frequencyTag => text()();
  TextColumn get summaryLead => text()();
  TextColumn get keyPointsJson => text()();
  TextColumn get confusionsJson => text()();
  TextColumn get trapNote => text()();
  TextColumn get bridgeNote => text()();
  TextColumn get reference => text()();
  IntColumn get sortOrder => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

// ---------------------------------------------------------------------------
// İlerleme Tabloları (Kullanıcı verisi — içerik tablolarına FK / cascade yok)
// ---------------------------------------------------------------------------

@DataClassName('McqAttemptRow')
class McqAttempts extends Table {
  @override
  String get tableName => 'mcq_attempts';

  TextColumn get questionId => text()();
  IntColumn get selectedIndex => integer()();
  BoolColumn get isCorrect => boolean()();
  IntColumn get eliminatedCount => integer()();
  IntColumn get secondsSpent => integer()();
  TextColumn get autopsyType => text().nullable()();
  IntColumn get answeredAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {questionId};
}

@DataClassName('McqAttemptLogRow')
@TableIndex(name: 'idx_mcq_log_question', columns: {#questionId})
class McqAttemptLog extends Table {
  @override
  String get tableName => 'mcq_attempt_log';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get questionId => text()();
  IntColumn get selectedIndex => integer()();
  BoolColumn get isCorrect => boolean()();
  IntColumn get eliminatedCount => integer()();
  IntColumn get secondsSpent => integer()();
  IntColumn get answeredAt => integer()();
}

@DataClassName('CardReviewRow')
class CardReviews extends Table {
  @override
  String get tableName => 'card_reviews';

  TextColumn get cardId => text()();
  IntColumn get reps => integer()();
  RealColumn get stabilityDays => real()();
  TextColumn get lastRating => text()();
  IntColumn get dueAt => integer()();
  IntColumn get reviewedAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {cardId};
}

@DataClassName('TfResultRow')
class TfResults extends Table {
  @override
  String get tableName => 'tf_results';

  TextColumn get itemId => text()();
  BoolColumn get isCorrect => boolean()();
  IntColumn get secondsSpent => integer().nullable()();
  IntColumn get answeredAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {itemId};
}

@DataClassName('ReadNoteRow')
class ReadNotes extends Table {
  @override
  String get tableName => 'read_notes';

  TextColumn get noteId => text()();
  IntColumn get readAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {noteId};
}

@DriftDatabase(
  tables: [
    ContentMeta,
    McqQuestions,
    Flashcards,
    TrueFalseItems,
    StudyNotes,
    McqAttempts,
    McqAttemptLog,
    CardReviews,
    TfResults,
    ReadNotes,
  ],
)
class TusDatabase extends _$TusDatabase {
  TusDatabase([QueryExecutor? executor]) : super(executor ?? openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
        },
      );
}
