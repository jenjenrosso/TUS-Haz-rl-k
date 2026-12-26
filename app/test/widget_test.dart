import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tus_pro/main.dart';
import 'package:tus_pro/models/tus_models.dart';
import 'package:tus_pro/services/study_store.dart';
import 'package:tus_pro/services/tus_score_calculator.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('ÖSYM 2026/2 score calculator calibration and 5% penalty', () {
    final top1000 = TusScoreCalculator.calculate(
      ttbtCorrect: 70,
      ttbtWrong: 16, // 66 net
      ktbtCorrect: 70,
      ktbtWrong: 16, // 66 net -> 132 total net
    );
    expect(top1000.ttbtNet, 66.0);
    expect(top1000.ktbtNet, 66.0);
    expect(top1000.kScore, greaterThanOrEqualTo(71.5));
    expect(top1000.kScore, lessThanOrEqualTo(74.0));
    expect(top1000.passedThreshold, isTrue);

    final penalized = TusScoreCalculator.calculate(
      ttbtCorrect: 70,
      ttbtWrong: 16,
      ktbtCorrect: 70,
      ktbtWrong: 16,
      applyFivePercentPenalty: true,
    );
    expect(penalized.kScore, closeTo(top1000.kScore * 0.95, 0.05));
  });

  test('StudyStore loads exactly 20 MCQs, 20 FSRS cards, and 20 True/False items with valid schema',
      () async {
    final store = StudyStore();
    await store.initialize();

    expect(store.mcqs.length, 20);
    expect(store.flashcards.length, 20);
    expect(store.trueFalses.length, 20);

    for (final q in store.mcqs) {
      expect(q.options.length, 5, reason: '${q.id} must have 5 options');
      expect(q.optionExplanations.length, 5,
          reason: '${q.id} must have 5 option explanations');
      expect(q.correctIndex, inInclusiveRange(0, 4));
      expect(q.trapNote.trim(), isNotEmpty);
      expect(q.bridgeNote.trim(), isNotEmpty);
      expect(q.reference.trim(), isNotEmpty);
    }

    for (final c in store.flashcards) {
      expect(c.front.trim(), isNotEmpty);
      expect(c.back.trim(), isNotEmpty);
      expect(c.reference.trim(), isNotEmpty);
    }

    final trueCount = store.trueFalses.where((e) => e.isTrue).length;
    final falseCount = store.trueFalses.where((e) => !e.isTrue).length;
    expect(trueCount, greaterThanOrEqualTo(8));
    expect(falseCount, greaterThanOrEqualTo(8));

    // Verify FSRS scheduling works
    final review = await store.rateFlashcard(store.flashcards.first.id, FsrsRating.good);
    expect(review.reps, 1);
    expect(review.stabilityDays, 3.0);
  });

  testWidgets('App boots and navigates all 5 study tabs cleanly',
      (WidgetTester tester) async {
    final store = StudyStore();
    await tester.runAsync(() async {
      await store.initialize();
    });

    await tester.pumpWidget(TusProApp(store: store));
    await tester.pumpAndSettle();

    expect(find.text('2027-TUS 1. Dönem'), findsOneWidget);

    // Navigate to Sorular tab (uses live 1s tempo timer, so use bounded pump)
    await tester.tap(find.text('Sorular'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Soru 1 / 20'), findsOneWidget);

    // Navigate to Kartlar tab
    await tester.tap(find.text('Kartlar'));
    await tester.pumpAndSettle();
    expect(find.text('Cevabı Göster'), findsOneWidget);
    await tester.tap(find.text('Cevabı Göster'));
    await tester.pumpAndSettle();
    expect(find.text('Yüksek Getirili Cevap'), findsOneWidget);

    // Navigate to D / Y tab
    await tester.tap(find.text('D / Y'));
    await tester.pumpAndSettle();
    expect(find.text('DOĞRU'), findsOneWidget);
    expect(find.text('YANLIŞ'), findsOneWidget);

    // Navigate to Pusula tab
    await tester.tap(find.text('Pusula'));
    await tester.pumpAndSettle();
    expect(find.text('2026/2 Puan & Sıralama Pusulası'), findsOneWidget);
  });
}
