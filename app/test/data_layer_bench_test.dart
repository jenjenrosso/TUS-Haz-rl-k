@Tags(['bench'])
library;

import 'dart:convert';

import 'package:drift/native.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tus_pro/data/content_seeder.dart';
import 'package:tus_pro/data/db/tus_database.dart';
import 'package:tus_pro/data/study_repository.dart';
import 'package:tus_pro/services/study_store.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const branches = [
    ('TTBT', 'Anatomi'),
    ('TTBT', 'Fizyoloji'),
    ('TTBT', 'Histoloji-Embriyoloji'),
    ('TTBT', 'Biyokimya'),
    ('TTBT', 'Mikrobiyoloji'),
    ('TTBT', 'Patoloji'),
    ('TTBT', 'Farmakoloji'),
    ('KTBT', 'Dahiliye'),
    ('KTBT', 'Pediatri'),
    ('KTBT', 'Genel Cerrahi'),
    ('KTBT', 'Kadın Doğum'),
    ('KTBT', 'Küçük Stajlar'),
  ];

  Map<String, String> buildSyntheticAssets() {
    final mcqs = List.generate(1500, (i) {
      final (session, branch) = branches[i % branches.length];
      return {
        'id': 'mcq_bench_$i',
        'session': session,
        'branch': branch,
        'subtopic': 'Alt Konu ${i % 8}',
        'difficulty': (i % 3) + 1,
        'isVignette': i.isEven,
        'hasNegativeStem': false,
        'frequencyTag': 'Sık',
        'stem': 'Sentetik performans testi sorusu #$i',
        'options': ['A-$i', 'B-$i', 'C-$i', 'D-$i', 'E-$i'],
        'correctIndex': i % 5,
        'optionExplanations': [
          'Yanlış: açıklama 0',
          'Yanlış: açıklama 1',
          'Yanlış: açıklama 2',
          'Yanlış: açıklama 3',
          'Yanlış: açıklama 4',
        ]..[i % 5] = 'Doğru: açıklama',
        'trapNote': 'Tuzak notu $i',
        'bridgeNote': 'Köprü notu $i',
        'reference': 'Referans $i',
      };
    });

    final cards = List.generate(2000, (i) {
      final (session, branch) = branches[i % branches.length];
      return {
        'id': 'fc_bench_$i',
        'session': session,
        'branch': branch,
        'category': 'Spot',
        'frequencyTag': 'Sık',
        'front': 'Ön yüz $i',
        'back': 'Arka yüz $i',
        'comparisonTip': 'İpucu $i',
        'reference': 'Referans $i',
      };
    });

    final tfs = List.generate(500, (i) {
      final (session, branch) = branches[i % branches.length];
      return {
        'id': 'tf_bench_$i',
        'session': session,
        'branch': branch,
        'statement': 'D/Y ifadesi $i',
        'isTrue': i.isEven,
        'explanation': 'Açıklama $i',
        'reference': 'Referans $i',
      };
    });

    final manifest = {
      'contentVersion': 100,
      'files': {
        'mcq': ['mcq_bench.json'],
        'flashcards': ['fc_bench.json'],
        'trueFalse': ['tf_bench.json'],
        'studyNotes': <String>[],
      },
    };

    return {
      'assets/data/content_manifest.json': jsonEncode(manifest),
      'assets/data/mcq_bench.json': jsonEncode(mcqs),
      'assets/data/fc_bench.json': jsonEncode(cards),
      'assets/data/tf_bench.json': jsonEncode(tfs),
    };
  }

  test('Katman 1 ölçek performansı: 1500 MCQ + 2000 Kart + 500 D/Y + 1500 cevap',
      () async {
    SharedPreferences.setMockInitialValues({});
    final assets = buildSyntheticAssets();
    Future<String> loader(String path) async => assets[path]!;

    final db = TusDatabase(NativeDatabase.memory());
    addTearDown(db.close);

    // 1. İlk tohumlama < 3 sn
    final seedWatch = Stopwatch()..start();
    final seeded = await ContentSeeder(db, assetLoader: loader).seedIfNeeded();
    seedWatch.stop();
    expect(seeded, isTrue);

    // 1500 MCQ cevabı ekle
    await db.batch((batch) {
      batch.insertAll(
        db.mcqAttempts,
        List.generate(
          1500,
          (i) => McqAttemptsCompanion.insert(
            questionId: 'mcq_bench_$i',
            selectedIndex: i % 5,
            isCorrect: i % 3 != 0,
            eliminatedCount: i % 4,
            secondsSpent: 20 + (i % 70),
            answeredAt: 1766000000000 + i,
          ),
        ),
      );
    });

    // 2. Tohumlanmış DB ile initialize() < 1 sn
    final initWatch = Stopwatch()..start();
    final store = StudyStore(database: db, assetLoader: loader);
    await store.initialize();
    initWatch.stop();
    expect(store.mcqs, hasLength(1500));
    expect(store.flashcards, hasLength(2000));
    expect(store.trueFalses, hasLength(500));
    expect(store.mcqAttempts, hasLength(1500));

    // 3. computeBranchPerformances() < 100 ms
    final repo = StudyRepository(db);
    final perfWatch = Stopwatch()..start();
    final perf = await repo.computeBranchPerformances();
    perfWatch.stop();
    expect(perf, hasLength(12));

    debugPrint(
      'BENCH SONUÇLARI: '
      'seed=${seedWatch.elapsedMilliseconds}ms, '
      'init=${initWatch.elapsedMilliseconds}ms, '
      'analytics=${perfWatch.elapsedMilliseconds}ms',
    );

    expect(seedWatch.elapsedMilliseconds, lessThan(3000));
    expect(initWatch.elapsedMilliseconds, lessThan(1000));
    expect(perfWatch.elapsedMilliseconds, lessThan(100));

    store.dispose();
  });
}
