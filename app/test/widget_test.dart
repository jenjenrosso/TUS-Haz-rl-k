import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tus_pro/data/db/tus_database.dart';
import 'package:tus_pro/main.dart';
import 'package:tus_pro/models/tus_models.dart';
import 'package:tus_pro/services/study_store.dart';
import 'package:tus_pro/services/tus_score_calculator.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final openDbs = <TusDatabase>[];

  StudyStore createTestStore() {
    final db = TusDatabase(NativeDatabase.memory());
    openDbs.add(db);
    return StudyStore(database: db);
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

  test(
      'StudyStore loads 180 MCQs, 160 FSRS cards, 150 True/False items, and 91 study notes (manifest v6) with valid schema',
      () async {
    final store = createTestStore();
    await store.initialize();

    expect(store.mcqs.length, 180);
    expect(store.flashcards.length, 160);
    expect(store.trueFalses.length, 150);
    expect(store.studyNotes.length, 91);
    expect(store.totalStudyItems, 490);
    expect(store.mcqs.where((q) => q.branch == 'Biyokimya').length, 22);
    expect(store.mcqs.where((q) => q.branch == 'Mikrobiyoloji').length, 22);
    expect(store.mcqs.where((q) => q.branch == 'Patoloji').length, 22);
    expect(store.mcqs.where((q) => q.branch == 'Farmakoloji').length, 22);
    expect(store.mcqs.where((q) => q.branch == 'Hematoloji').length, 20);
    expect(store.mcqs.where((q) => q.branch == 'Pediatri').length, 17);
    expect(store.mcqs.where((q) => q.branch == 'Genel Cerrahi').length, 17);
    expect(store.flashcards.where((c) => c.branch == 'Hematoloji').length, 10);
    expect(store.trueFalses.where((t) => t.branch == 'Hematoloji').length, 10);
    expect(store.studyNotes.where((n) => n.branch == 'Hematoloji').length, 10);
    expect(store.studyNotes.where((n) => n.branch == 'Pediatri').length, 7);
    expect(
        store.studyNotes.where((n) => n.branch == 'Genel Cerrahi').length, 7);

    for (final q in store.mcqs) {
      expect(q.options.length, 5, reason: '${q.id} must have 5 options');
      expect(q.optionExplanations.length, 5,
          reason: '${q.id} must have 5 option explanations');
      expect(q.correctIndex, inInclusiveRange(0, 4));
      expect(q.trapNote.trim(), isNotEmpty);
      expect(q.bridgeNote.trim(), isNotEmpty);
      expect(q.reference.trim(), isNotEmpty);

      // Every MCQ branch/subtopic must map to a study note
      final matched = store.findNoteFor(branch: q.branch, subtopic: q.subtopic);
      expect(matched, isNotNull,
          reason: 'Missing study note for ${q.branch} / ${q.subtopic}');
    }

    for (final c in store.flashcards) {
      expect(c.front.trim(), isNotEmpty);
      expect(c.back.trim(), isNotEmpty);
      expect(c.reference.trim(), isNotEmpty);
    }

    for (final n in store.studyNotes) {
      expect(n.title.trim(), isNotEmpty);
      expect(n.summaryLead.trim(), isNotEmpty);
      expect(n.keyPoints, isNotEmpty);
      expect(n.confusions, isNotEmpty);
      expect(n.trapNote.trim(), isNotEmpty);
      expect(n.reference.trim(), isNotEmpty);
      expect(n.readingMinutes, inInclusiveRange(1, 3));
    }

    // All 13 branches (12 canonical + Hematoloji) present across data files are covered by study notes
    final noteBranchSet = store.noteBranches.toSet();
    expect(noteBranchSet, containsAll(store.allBranches));
    expect(noteBranchSet.length, 13);

    final trueCount = store.trueFalses.where((e) => e.isTrue).length;
    final falseCount = store.trueFalses.where((e) => !e.isTrue).length;
    expect(trueCount, greaterThanOrEqualTo(8));
    expect(falseCount, greaterThanOrEqualTo(8));

    // Verify FSRS scheduling works
    final review =
        await store.rateFlashcard(store.flashcards.first.id, FsrsRating.good);
    expect(review.reps, 1);
    expect(review.stabilityDays, 3.0);

    // Verify read note tracking and reset
    await store.markNoteRead(store.studyNotes.first.id);
    expect(store.readNotesCount, 1);
    await store.toggleNoteRead(store.studyNotes.first.id);
    expect(store.readNotesCount, 0);
  });

  test('Branch and subtopic performance analytics aggregate MCQ and D/Y accurately',
      () async {
    final store = createTestStore();
    await store.initialize();

    final dahiliyeMcqs =
        store.mcqs.where((q) => q.branch == 'Dahiliye').take(3).toList();
    final patolojiMcqs =
        store.mcqs.where((q) => q.branch == 'Patoloji').take(2).toList();
    final dahiliyeTf =
        store.trueFalses.firstWhere((t) => t.branch == 'Dahiliye');
    final patolojiTf =
        store.trueFalses.firstWhere((t) => t.branch == 'Patoloji');

    // Dahiliye: 3 correct MCQ + 1 correct D/Y => 4/4 (100% Güçlü), avg time (30+40+50+8)/4 = 32s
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

    // Patoloji: 1 correct MCQ + 1 wrong MCQ + 1 wrong D/Y => 1/3 (33% Kritik Zayıf)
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

    // Tier boundary checks
    expect(PerformanceTier.fromAccuracy(0.75), PerformanceTier.strong);
    expect(PerformanceTier.fromAccuracy(0.74), PerformanceTier.developing);
    expect(PerformanceTier.fromAccuracy(0.50), PerformanceTier.developing);
    expect(PerformanceTier.fromAccuracy(0.49), PerformanceTier.weak);

    final strongest = store.strongestBranch!;
    final weakest = store.weakestBranch!;
    expect(strongest.branch, 'Dahiliye');
    expect(strongest.accuracyPercent, 100);
    expect(strongest.tier, PerformanceTier.strong);
    expect(strongest.avgSeconds, closeTo(32.0, 0.01));

    expect(weakest.branch, 'Patoloji');
    expect(weakest.correctCount, 1);
    expect(weakest.wrongCount, 2);
    expect(weakest.accuracyPercent, 33);
    expect(weakest.tier, PerformanceTier.weak);
    expect(weakest.avgSeconds, closeTo(54.0, 0.01));
    expect(weakest.subtopics.length, 2);
  });

  testWidgets('App boots and navigates all 5 study tabs cleanly',
      (WidgetTester tester) async {
    final store = createTestStore();
    await tester.runAsync(() async {
      await store.initialize();
    });

    await tester.pumpWidget(TusProApp(store: store));
    await tester.pumpAndSettle();

    expect(find.text('2027-TUS 1. Dönem'), findsOneWidget);
    expect(find.text('Genel Çalışma İlerlemesi (0 / 490 öğe)'), findsOneWidget);
    expect(find.text('Hap Föyler (Kısa Özet Notlar)'), findsOneWidget);

    // Navigate to Sorular tab (uses live 1s tempo timer, so use bounded pump)
    await tester.tap(find.text('Sorular'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Soru 1 / 180'), findsOneWidget);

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
    expect(find.text('Branş & Alt Konu Karnesi'), findsOneWidget);
    expect(find.text('2026/2 Puan & Sıralama Pusulası'), findsOneWidget);
  });

  testWidgets(
      'Hap Föyler routes to filtered branch MCQs and Flashcards, and Analytics highlights weak areas',
      (WidgetTester tester) async {
    final store = createTestStore();
    await tester.runAsync(() async {
      await store.initialize();
      final dahiliyeMcqs =
          store.mcqs.where((q) => q.branch == 'Dahiliye').toList();
      for (final q in dahiliyeMcqs) {
        await store.recordMcqAttempt(
          question: q,
          selectedIndex: q.correctIndex,
          eliminatedCount: 2,
          secondsSpent: 45,
        );
      }
      final patolojiMcq =
          store.mcqs.firstWhere((q) => q.branch == 'Patoloji');
      await store.recordMcqAttempt(
        question: patolojiMcq,
        selectedIndex: (patolojiMcq.correctIndex + 1) % 5,
        eliminatedCount: 0,
        secondsSpent: 90,
      );
    });

    await tester.pumpWidget(TusProApp(store: store));
    await tester.pumpAndSettle();

    // Open Hap Föyler from HomeScreen tile
    await tester.tap(find.text('Hap Föyler (Kısa Özet Notlar)'));
    await tester.pumpAndSettle();
    expect(find.text('Hap Föyler • Kısa Özet Notlar'), findsOneWidget);

    final patolojiMcqCount =
        store.mcqs.where((q) => q.branch == 'Patoloji').length;
    final patolojiCardCount =
        store.flashcards.where((c) => c.branch == 'Patoloji').length;

    // Open first note (Patoloji) and jump to branch MCQs
    await tester.tap(find.text('B-Hücreli Lenfomalar: CD Profilleri & Translokasyonlar'));
    await tester.pumpAndSettle();
    expect(find.text('Çekirdek Mekanizma & Tanı Kriterleri'), findsOneWidget);
    expect(
      find.text('Bu Branşın Sorularını Çöz ($patolojiMcqCount)'),
      findsOneWidget,
    );
    await tester.tap(find.text('Bu Branşın Sorularını Çöz ($patolojiMcqCount)'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Soru 1 / $patolojiMcqCount'), findsOneWidget);

    // Open Hap Föyler via AppBar button and jump to branch Flashcards
    await tester.tap(find.byTooltip('Hap Föyler (Özet Notlar)'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('B-Hücreli Lenfomalar: CD Profilleri & Translokasyonlar'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bu Branşın Kartlarını Çalış ($patolojiCardCount)'));
    await tester.pumpAndSettle();
    expect(find.text('Kart 1 / $patolojiCardCount'), findsOneWidget);

    // Verify Pusula shows personal summary banner + weak shortcuts
    await tester.tap(find.text('Pusula'));
    await tester.pumpAndSettle();
    expect(
      find.text(
        'En güçlü alanın: Dahiliye (%100) · En kritik alanın: Patoloji (%0)',
      ),
      findsOneWidget,
    );
    expect(find.text('Zayıf Soruları Çöz'), findsOneWidget);
    expect(find.text('Özeti Oku'), findsWidgets);
  });
}
