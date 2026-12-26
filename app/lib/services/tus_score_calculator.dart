import 'dart:math';

import '../models/tus_models.dart';

/// ÖSYM 2026-TUS 2. Dönem (100+100 soru, 0.4/0.6 ağırlık, %5 kesinti)
/// kalibrasyonuna dayalı tahmini K ve T puan / sıralama motoru.
class TusScoreCalculator {
  static double computeNet(int correct, int wrong) {
    return correct - (wrong / 4.0);
  }

  /// 2026/2 kalibrasyonu:
  /// 100+100 formatında 0,4 TTBT + 0,6 KTBT ağırlıklı K puanı:
  /// ~20 toplam net ≈ 45.0 puan | ~81 net ≈ 60.0 | ~101 net ≈ 65.0 |
  /// ~121 net ≈ 70.0 | ~132 net ≈ 72.7 (ilk 1.000) | ~156 net ≈ 78.7 (ilk 100)
  static TusScoreResult calculate({
    required int ttbtCorrect,
    required int ttbtWrong,
    required int ktbtCorrect,
    required int ktbtWrong,
    bool applyFivePercentPenalty = false,
  }) {
    final double ttbtNet = computeNet(ttbtCorrect, ttbtWrong).clamp(-25.0, 100.0);
    final double ktbtNet = computeNet(ktbtCorrect, ktbtWrong).clamp(-25.0, 100.0);

    // K puanında 1 KTBT neti ≈ 1.8 TTBT neti etkisine yakın kalibreli doğrusal yaklaşım
    // (Eşit 66+66=132 nette ~72.7; 50+50=100 nette ~64.9; 20+20=40 nette ~50.1; 10+10=20 nette ~45.1)
    double rawK = 40.15 + (0.175 * ttbtNet) + (0.318 * ktbtNet);
    double rawT = 40.15 + (0.318 * ttbtNet) + (0.175 * ktbtNet);

    rawK = rawK.clamp(20.0, 85.0);
    rawT = rawT.clamp(20.0, 85.0);

    if (applyFivePercentPenalty) {
      rawK *= 0.95;
      rawT *= 0.95;
    }

    final int rank = _estimateRank(rawK);
    final String band = _unlockedBandForK(rawK);

    return TusScoreResult(
      ttbtNet: ttbtNet,
      ktbtNet: ktbtNet,
      kScore: double.parse(rawK.toStringAsFixed(2)),
      tScore: double.parse(rawT.toStringAsFixed(2)),
      estimatedRank: rank,
      passedThreshold: rawK >= 45.0,
      unlockedBand: band,
    );
  }

  static int _estimateRank(double kScore) {
    // 2026-TUS 2. Dönem 34.129 aday kalibrasyon noktaları
    const points = <List<double>>[
      [85.0, 1],
      [80.0, 50],
      [78.7, 100],
      [76.7, 250],
      [74.9, 500],
      [72.7, 1000],
      [70.0, 1850],
      [67.2, 3000],
      [65.0, 4250],
      [60.0, 7750],
      [55.0, 12500],
      [50.0, 22400],
      [45.0, 29700],
      [30.0, 34000],
    ];

    if (kScore >= points.first[0]) return 1;
    if (kScore <= points.last[0]) return 34129;

    for (var i = 0; i < points.length - 1; i++) {
      final hiScore = points[i][0];
      final hiRank = points[i][1];
      final loScore = points[i + 1][0];
      final loRank = points[i + 1][1];
      if (kScore <= hiScore && kScore >= loScore) {
        final ratio = (hiScore - kScore) / max(0.01, hiScore - loScore);
        return (hiRank + ratio * (loRank - hiRank)).round();
      }
    }
    return 34129;
  }

  static String _unlockedBandForK(double kScore) {
    if (kScore < 45.0) {
      return '45 tercih barajı altında (Tercih hakkı için ≥45 puan gerekir)';
    }
    if (kScore >= 72.5) {
      return 'İlk 1.000 bandı — Dermatoloji, Plastik Cerrahi, Göz, FTR dahil tüm dallar';
    }
    if (kScore >= 69.0) {
      return 'İlk 2.200 bandı — Göz, KBB, FTR, Psikiyatri, Radyoloji';
    }
    if (kScore >= 64.0) {
      return 'İlk 5.000 bandı — Radyoloji, Psikiyatri, Üroloji, Enfeksiyon, Patoloji';
    }
    if (kScore >= 58.0) {
      return 'İlk 9.500 bandı — Ortopedi, Kardiyoloji, Nöroloji, Dahiliye, Anestezi';
    }
    return 'Baraj üstü — Dahiliye, Pediatri, Aile Hekimliği, Acil Tıp, Genel Cerrahi';
  }
}
