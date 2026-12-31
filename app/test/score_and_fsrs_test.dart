import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tus_pro/data/db/tus_database.dart';
import 'package:tus_pro/models/tus_models.dart';
import 'package:tus_pro/services/study_store.dart';
import 'package:tus_pro/services/tus_score_calculator.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('TusScoreCalculator sınır ve kalibrasyon testleri', () {
    test('net hesabı 4 yanlış 1 doğru kuralını uygular', () {
      expect(TusScoreCalculator.computeNet(80, 20), 75.0);
      expect(TusScoreCalculator.computeNet(0, 100), -25.0);
      expect(TusScoreCalculator.computeNet(100, 0), 100.0);
      expect(TusScoreCalculator.computeNet(50, 3), 49.25);
    });

    test('tam net ve negatif net uç sınırları güvenli şekilde kırpılır', () {
      final perfect = TusScoreCalculator.calculate(
        ttbtCorrect: 100,
        ttbtWrong: 0,
        ktbtCorrect: 100,
        ktbtWrong: 0,
      );
      expect(perfect.kScore, 85.0);
      expect(perfect.tScore, 85.0);
      expect(perfect.estimatedRank, 1);
      expect(perfect.passedThreshold, isTrue);
      expect(perfect.unlockedBand, contains('İlk 1.000'));

      final worst = TusScoreCalculator.calculate(
        ttbtCorrect: 0,
        ttbtWrong: 100,
        ktbtCorrect: 0,
        ktbtWrong: 100,
      );
      expect(worst.ttbtNet, -25.0);
      expect(worst.ktbtNet, -25.0);
      expect(worst.kScore, 27.82);
      expect(worst.estimatedRank, 34129);
      expect(worst.passedThreshold, isFalse);
      expect(worst.unlockedBand, contains('45 tercih barajı altında'));
    });

    test('K puanı KTBT ağırlıklı, T puanı TTBT ağırlıklıdır', () {
      final clinicalHeavy = TusScoreCalculator.calculate(
        ttbtCorrect: 50,
        ttbtWrong: 0,
        ktbtCorrect: 80,
        ktbtWrong: 0,
      );
      final basicHeavy = TusScoreCalculator.calculate(
        ttbtCorrect: 80,
        ttbtWrong: 0,
        ktbtCorrect: 50,
        ktbtWrong: 0,
      );

      expect(clinicalHeavy.kScore, greaterThan(clinicalHeavy.tScore));
      expect(basicHeavy.tScore, greaterThan(basicHeavy.kScore));
      expect(clinicalHeavy.kScore, closeTo(basicHeavy.tScore, 0.01));
    });

    test('45 puan barajı ve %5 kesinti geçişi doğru sınıflandırılır', () {
      final borderline = TusScoreCalculator.calculate(
        ttbtCorrect: 12,
        ttbtWrong: 0,
        ktbtCorrect: 12,
        ktbtWrong: 0,
      );
      expect(borderline.kScore, greaterThanOrEqualTo(45.0));
      expect(borderline.passedThreshold, isTrue);

      final penalized = TusScoreCalculator.calculate(
        ttbtCorrect: 12,
        ttbtWrong: 0,
        ktbtCorrect: 12,
        ktbtWrong: 0,
        applyFivePercentPenalty: true,
      );
      expect(penalized.kScore, lessThan(45.0));
      expect(penalized.passedThreshold, isFalse);
      expect(penalized.estimatedRank, greaterThan(borderline.estimatedRank));
    });
  });

  group('StudyStore FSRS zamanlama ve dinamik sayaç testleri', () {
    test('FSRS dereceleri stabilite ve tekrar sayısını tutarlı günceller',
        () async {
      final db = TusDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final store = StudyStore(database: db);
      addTearDown(store.dispose);
      await store.initialize();

      final cardId = store.flashcards.first.id;
      final r1 = await store.rateFlashcard(cardId, FsrsRating.good);
      expect(r1.reps, 1);
      expect(r1.stabilityDays, 3.0);
      expect(store.masteredFlashcardsCount, 1);

      final r2 = await store.rateFlashcard(cardId, FsrsRating.easy);
      expect(r2.reps, 2);
      expect(r2.stabilityDays, closeTo(9.3, 0.01));

      final r3 = await store.rateFlashcard(cardId, FsrsRating.hard);
      expect(r3.reps, 3);
      expect(r3.stabilityDays, closeTo(11.63, 0.02));

      final r4 = await store.rateFlashcard(cardId, FsrsRating.again);
      expect(r4.reps, 0);
      expect(r4.stabilityDays, closeTo(4.65, 0.02));
      expect(r4.dueTimestampMs, lessThan(r3.dueTimestampMs));
    });

    test('totalStudyItems tüm çözülebilir modüllerin toplamını döner',
        () async {
      final db = TusDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final store = StudyStore(database: db);
      addTearDown(store.dispose);
      await store.initialize();

      expect(
        store.totalStudyItems,
        store.mcqs.length + store.flashcards.length + store.trueFalses.length,
      );
      expect(store.totalSolvedToday, 0);
    });
  });
}
