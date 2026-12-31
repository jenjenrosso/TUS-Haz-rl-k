import 'dart:convert';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tus_pro/data/content_seeder.dart';
import 'package:tus_pro/data/db/tus_database.dart';
import 'package:tus_pro/data/legacy_prefs_migrator.dart';
import 'package:tus_pro/data/study_repository.dart';
import 'package:tus_pro/models/tus_models.dart';
import 'package:tus_pro/services/study_store.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final openDbs = <TusDatabase>[];

  TusDatabase createMemoryDb() {
    final db = TusDatabase(NativeDatabase.memory());
    openDbs.add(db);
    return db;
  }

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  tearDown(() async {
    for (final db in openDbs) {
      await db.close();
    }
    openDbs.clear();
  });

  test('1. Tohumlama: boş DB -> initialize() -> 453/470/236/126 ve content_version = 11',
      () async {
    final db = createMemoryDb();
    final store = StudyStore(database: db);
    await store.initialize();

    expect(await db.select(db.mcqQuestions).get(), hasLength(453));
    expect(await db.select(db.flashcards).get(), hasLength(470));
    expect(await db.select(db.trueFalseItems).get(), hasLength(236));
    expect(await db.select(db.studyNotes).get(), hasLength(126));

    final versionRow = await (db.select(db.contentMeta)
          ..where((t) => t.key.equals(ContentSeeder.metaContentVersionKey)))
        .getSingle();
    expect(versionRow.value, '11');

    final seededAtRow = await (db.select(db.contentMeta)
          ..where((t) => t.key.equals(ContentSeeder.metaSeededAtKey)))
        .getSingle();
    expect(seededAtRow.value, isNotEmpty);

    store.dispose();
  });

  test('2. İdempotans: aynı DB ile ikinci initialize/seed satırları çoğaltmaz',
      () async {
    final db = createMemoryDb();
    final store1 = StudyStore(database: db);
    await store1.initialize();

    final seededAgain = await ContentSeeder(db).seedIfNeeded();
    expect(seededAgain, isFalse);

    final store2 = StudyStore(database: db);
    await store2.initialize();

    expect(store2.mcqs, hasLength(453));
    expect(store2.flashcards, hasLength(470));
    expect(store2.trueFalses, hasLength(236));
    expect(store2.studyNotes, hasLength(126));

    store1.dispose();
    store2.dispose();
  });

  test(
      '3. Sürüm yükseltme: content_version 1 yapılınca yeniden tohumlanır, ilerleme korunur',
      () async {
    final db = createMemoryDb();
    final store = StudyStore(database: db);
    await store.initialize();

    final firstMcq = store.mcqs.first;
    final firstCard = store.flashcards.first;
    final firstTf = store.trueFalses.first;
    final firstNote = store.studyNotes.first;

    await store.recordMcqAttempt(
      question: firstMcq,
      selectedIndex: firstMcq.correctIndex,
      eliminatedCount: 2,
      secondsSpent: 40,
    );
    await store.rateFlashcard(firstCard.id, FsrsRating.good);
    await store.recordTrueFalse(
      itemId: firstTf.id,
      isCorrect: true,
      currentStreak: 1,
      secondsSpent: 9,
    );
    await store.markNoteRead(firstNote.id);

    // Eski sürüm simülasyonu + manifestte olmayan yetim içerik satırı ekle
    await db.into(db.contentMeta).insertOnConflictUpdate(
          ContentMetaCompanion.insert(
            key: ContentSeeder.metaContentVersionKey,
            value: '1',
          ),
        );
    await db.into(db.mcqQuestions).insert(
          McqQuestionsCompanion.insert(
            id: 'mcq_obsolete_999',
            session: 'TTBT',
            branch: 'Patoloji',
            subtopic: 'Eski',
            difficulty: 1,
            isVignette: false,
            hasNegativeStem: false,
            frequencyTag: 'Test',
            stem: 'Eski soru',
            optionsJson: '["A","B","C","D","E"]',
            correctIndex: 0,
            optionExplanationsJson:
                '["Doğru:","Yanlış:","Yanlış:","Yanlış:","Yanlış:"]',
            trapNote: 't',
            bridgeNote: 'b',
            reference: 'r',
            sortOrder: 999,
          ),
        );

    final reseeded = await ContentSeeder(db).seedIfNeeded();
    expect(reseeded, isTrue);

    final mcqsAfter = await db.select(db.mcqQuestions).get();
    expect(mcqsAfter, hasLength(453));
    expect(mcqsAfter.any((r) => r.id == 'mcq_obsolete_999'), isFalse);

    final versionRow = await (db.select(db.contentMeta)
          ..where((t) => t.key.equals(ContentSeeder.metaContentVersionKey)))
        .getSingle();
    expect(versionRow.value, '11');

    // İlerleme tabloları eksiksiz korunmalı
    expect(await db.select(db.mcqAttempts).get(), hasLength(1));
    expect(await db.select(db.mcqAttemptLog).get(), hasLength(1));
    expect(await db.select(db.cardReviews).get(), hasLength(1));
    expect(await db.select(db.tfResults).get(), hasLength(1));
    expect(await db.select(db.readNotes).get(), hasLength(1));

    store.dispose();
  });

  test(
      '4. Eski veri göçü: 5 prefs anahtarı kayıpsız taşınır, bayrak true olur, eski anahtarlar korunur',
      () async {
    const attemptTs = 1766000000000;
    final legacyAttempt = const McqAttempt(
      questionId: 'mcq_01',
      selectedIndex: 2,
      isCorrect: false,
      eliminatedCount: 3,
      secondsSpent: 65,
      timestampMs: attemptTs,
      autopsyType: ErrorAutopsyType.dikkat,
    ).toJson();
    final legacyCard = const CardReviewState(
      cardId: 'fc_01',
      reps: 2,
      stabilityDays: 6.6,
      lastRating: 'good',
      dueTimestampMs: 1766500000000,
    ).toJson();

    SharedPreferences.setMockInitialValues({
      LegacyPrefsMigrator.legacyMcqAttemptsKey:
          jsonEncode({'mcq_01': legacyAttempt}),
      LegacyPrefsMigrator.legacyCardReviewsKey:
          jsonEncode({'fc_01': legacyCard}),
      LegacyPrefsMigrator.legacyTfResultsKey:
          jsonEncode({'tf_01': true, 'tf_02': false}),
      LegacyPrefsMigrator.legacyTfTimesKey: jsonEncode({'tf_01': 7}),
      LegacyPrefsMigrator.legacyReadNotesKey: ['note_01', 'note_02'],
    });

    final db = createMemoryDb();
    final store = StudyStore(database: db);
    await store.initialize();

    expect(store.mcqAttempts['mcq_01']?.secondsSpent, 65);
    expect(store.mcqAttempts['mcq_01']?.eliminatedCount, 3);
    expect(store.mcqAttempts['mcq_01']?.timestampMs, attemptTs);
    expect(store.mcqAttempts['mcq_01']?.autopsyType, ErrorAutopsyType.dikkat);
    expect(store.cardReviews['fc_01']?.stabilityDays, 6.6);
    expect(store.cardReviews['fc_01']?.reps, 2);
    expect(store.tfResults, {'tf_01': true, 'tf_02': false});
    expect(store.tfTimes, {'tf_01': 7});
    expect(store.readNoteIds, {'note_01', 'note_02'});

    // mcq_attempt_log'a da bir satır yazılmış olmalı
    final logs = await db.select(db.mcqAttemptLog).get();
    expect(logs, hasLength(1));
    expect(logs.first.questionId, 'mcq_01');
    expect(logs.first.answeredAt, attemptTs);

    // Bayrak true ve eski anahtarlar hâlâ prefs'te mevcut (v1.3.0'a kadar silinmez)
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getBool(LegacyPrefsMigrator.migratedFlagKey), isTrue);
    expect(prefs.containsKey(LegacyPrefsMigrator.legacyMcqAttemptsKey), isTrue);
    expect(prefs.containsKey(LegacyPrefsMigrator.legacyCardReviewsKey), isTrue);
    expect(prefs.containsKey(LegacyPrefsMigrator.legacyTfResultsKey), isTrue);
    expect(prefs.containsKey(LegacyPrefsMigrator.legacyTfTimesKey), isTrue);
    expect(prefs.containsKey(LegacyPrefsMigrator.legacyReadNotesKey), isTrue);

    // İdempotans: bayrak silinip tekrar çalışsa bile log satırı çoğalmamalı
    await prefs.setBool(LegacyPrefsMigrator.migratedFlagKey, false);
    await LegacyPrefsMigrator(db).migrateIfNeeded(prefs);
    expect(await db.select(db.mcqAttemptLog).get(), hasLength(1));

    store.dispose();
  });

  test('5. Bozuk eski veri: bozuk JSON göçü çökertmez, sağlam kayıtlar taşınır',
      () async {
    final validAttempt = const McqAttempt(
      questionId: 'mcq_02',
      selectedIndex: 1,
      isCorrect: true,
      eliminatedCount: 1,
      secondsSpent: 33,
      timestampMs: 1766000001000,
    ).toJson();

    SharedPreferences.setMockInitialValues({
      LegacyPrefsMigrator.legacyMcqAttemptsKey: jsonEncode({
        'mcq_02': validAttempt,
        'mcq_bad': {'questionId': 123, 'selectedIndex': 'oops'},
      }),
      LegacyPrefsMigrator.legacyCardReviewsKey: '{bozuk-json',
      LegacyPrefsMigrator.legacyTfResultsKey:
          jsonEncode({'tf_01': true, 'tf_bad': 'yes'}),
      LegacyPrefsMigrator.legacyTfTimesKey: jsonEncode({'tf_01': 11}),
      LegacyPrefsMigrator.legacyReadNotesKey: ['note_01'],
    });

    final db = createMemoryDb();
    final store = StudyStore(database: db);
    await store.initialize();

    expect(store.mcqAttempts.keys, ['mcq_02']);
    expect(store.cardReviews, isEmpty);
    expect(store.tfResults, {'tf_01': true});
    expect(store.tfTimes, {'tf_01': 11});
    expect(store.readNoteIds, {'note_01'});

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getBool(LegacyPrefsMigrator.migratedFlagKey), isTrue);

    store.dispose();
  });

  test(
      '6. SQL analitiği: Dahiliye (%100, 32 sn) ve Patoloji (%33, 1D-2Y, 54 sn) birebir eşleşir',
      () async {
    final db = createMemoryDb();
    final store = StudyStore(database: db);
    await store.initialize();

    final dahiliyeMcqs =
        store.mcqs.where((q) => q.branch == 'Dahiliye').take(3).toList();
    final patolojiMcqs =
        store.mcqs.where((q) => q.branch == 'Patoloji').take(2).toList();
    final dahiliyeTf =
        store.trueFalses.firstWhere((t) => t.branch == 'Dahiliye');
    final patolojiTf =
        store.trueFalses.firstWhere((t) => t.branch == 'Patoloji');

    for (var i = 0; i < dahiliyeMcqs.length; i++) {
      final q = dahiliyeMcqs[i];
      await store.recordMcqAttempt(
        question: q,
        selectedIndex: q.correctIndex,
        eliminatedCount: 2,
        secondsSpent: 30 + (i * 10),
      );
    }
    await store.recordTrueFalse(
      itemId: dahiliyeTf.id,
      isCorrect: true,
      currentStreak: 1,
      secondsSpent: 8,
    );

    await store.recordMcqAttempt(
      question: patolojiMcqs[0],
      selectedIndex: patolojiMcqs[0].correctIndex,
      eliminatedCount: 0,
      secondsSpent: 60,
    );
    await store.recordMcqAttempt(
      question: patolojiMcqs[1],
      selectedIndex: (patolojiMcqs[1].correctIndex + 1) % 5,
      eliminatedCount: 1,
      secondsSpent: 90,
    );
    await store.recordTrueFalse(
      itemId: patolojiTf.id,
      isCorrect: false,
      currentStreak: 0,
      secondsSpent: 12,
    );

    final repo = StudyRepository(db);
    final sqlPerf = await repo.computeBranchPerformances();
    expect(sqlPerf, hasLength(2));

    expect(sqlPerf.first.branch, 'Patoloji');
    expect(sqlPerf.first.correctCount, 1);
    expect(sqlPerf.first.wrongCount, 2);
    expect(sqlPerf.first.accuracyPercent, 33);
    expect(sqlPerf.first.avgSeconds, closeTo(54.0, 0.01));
    expect(sqlPerf.first.subtopics, hasLength(2));

    expect(sqlPerf.last.branch, 'Dahiliye');
    expect(sqlPerf.last.correctCount, 4);
    expect(sqlPerf.last.wrongCount, 0);
    expect(sqlPerf.last.accuracyPercent, 100);
    expect(sqlPerf.last.avgSeconds, closeTo(32.0, 0.01));

    // Store facade önbelleği de SQL sonucu ile birebir aynı olmalı
    expect(store.strongestBranch!.branch, 'Dahiliye');
    expect(store.strongestBranch!.avgSeconds, closeTo(32.0, 0.01));
    expect(store.weakestBranch!.branch, 'Patoloji');
    expect(store.weakestBranch!.avgSeconds, closeTo(54.0, 0.01));

    // Süre 0 verildiğinde mevcut D/Y süresi korunmalı
    await store.recordTrueFalse(
      itemId: dahiliyeTf.id,
      isCorrect: true,
      currentStreak: 2,
      secondsSpent: 0,
    );
    expect((await repo.loadTfTimes())[dahiliyeTf.id], 8);

    store.dispose();
  });

  test('7. Sıfırlama: resetAllProgress() 5 ilerleme tablosunu boşaltır, içeriği korur',
      () async {
    final db = createMemoryDb();
    final store = StudyStore(database: db);
    await store.initialize();

    await store.recordMcqAttempt(
      question: store.mcqs.first,
      selectedIndex: store.mcqs.first.correctIndex,
      eliminatedCount: 1,
      secondsSpent: 20,
    );
    await store.rateFlashcard(store.flashcards.first.id, FsrsRating.easy);
    await store.recordTrueFalse(
      itemId: store.trueFalses.first.id,
      isCorrect: true,
      currentStreak: 1,
      secondsSpent: 6,
    );
    await store.markNoteRead(store.studyNotes.first.id);

    await store.resetAllProgress();

    expect(await db.select(db.mcqAttempts).get(), isEmpty);
    expect(await db.select(db.mcqAttemptLog).get(), isEmpty);
    expect(await db.select(db.cardReviews).get(), isEmpty);
    expect(await db.select(db.tfResults).get(), isEmpty);
    expect(await db.select(db.readNotes).get(), isEmpty);

    expect(await db.select(db.mcqQuestions).get(), hasLength(453));
    expect(await db.select(db.flashcards).get(), hasLength(470));
    expect(await db.select(db.trueFalseItems).get(), hasLength(236));
    expect(await db.select(db.studyNotes).get(), hasLength(126));
    expect(store.branchPerformances, isEmpty);

    store.dispose();
  });

  test('8. Kalıcılık: dosya tabanlı DB kapatılıp yeniden açıldığında yanıtlar korunur',
      () async {
    final tempDir = await Directory.systemTemp.createTemp('tus_pro_db_test_');
    final dbFile = File('${tempDir.path}/tus_pro_test.sqlite');
    addTearDown(() async {
      if (tempDir.existsSync()) {
        await tempDir.delete(recursive: true);
      }
    });

    final db1 = TusDatabase(NativeDatabase(dbFile));
    final store1 = StudyStore(database: db1);
    await store1.initialize();
    final q = store1.mcqs.first;
    await store1.recordMcqAttempt(
      question: q,
      selectedIndex: q.correctIndex,
      eliminatedCount: 2,
      secondsSpent: 47,
    );
    await store1.setMcqAutopsy(q.id, ErrorAutopsyType.yorum);
    await store1.rateFlashcard(store1.flashcards.first.id, FsrsRating.hard);
    await store1.recordTrueFalse(
      itemId: store1.trueFalses.first.id,
      isCorrect: false,
      currentStreak: 0,
      secondsSpent: 15,
    );
    await store1.markNoteRead(store1.studyNotes.first.id);
    store1.dispose();
    await db1.close();

    final db2 = TusDatabase(NativeDatabase(dbFile));
    final store2 = StudyStore(database: db2);
    await store2.initialize();

    expect(store2.mcqAttempts[q.id]?.secondsSpent, 47);
    expect(store2.mcqAttempts[q.id]?.autopsyType, ErrorAutopsyType.yorum);
    expect(store2.cardReviews[store2.flashcards.first.id]?.reps, 1);
    expect(store2.tfResults[store2.trueFalses.first.id], isFalse);
    expect(store2.tfTimes[store2.trueFalses.first.id], 15);
    expect(store2.isNoteRead(store2.studyNotes.first.id), isTrue);
    expect(store2.branchPerformances, isNotEmpty);

    store2.dispose();
    await db2.close();
  });

  test('9. Bozuk asset dosyası: transaction geri alınır, önceki içerik korunur',
      () async {
    final db = createMemoryDb();
    final store = StudyStore(database: db);
    await store.initialize();
    expect(await db.select(db.mcqQuestions).get(), hasLength(453));

    // Sürümü düşür ve bozuk JSON döndüren loader ile tekrar dene
    await db.into(db.contentMeta).insertOnConflictUpdate(
          ContentMetaCompanion.insert(
            key: ContentSeeder.metaContentVersionKey,
            value: '1',
          ),
        );

    final seeded = await ContentSeeder(
      db,
      assetLoader: (path) async {
        if (path.endsWith('content_manifest.json')) {
          return jsonEncode({
            'contentVersion': 5,
            'files': {
              'mcq': ['broken.json'],
              'flashcards': [],
              'trueFalse': [],
              'studyNotes': [],
            },
          });
        }
        return '{not-valid-json';
      },
    ).seedIfNeeded();

    expect(seeded, isFalse);
    expect(await db.select(db.mcqQuestions).get(), hasLength(453));
    final versionRow = await (db.select(db.contentMeta)
          ..where((t) => t.key.equals(ContentSeeder.metaContentVersionKey)))
        .getSingle();
    expect(versionRow.value, '1');

    store.dispose();
  });
}
