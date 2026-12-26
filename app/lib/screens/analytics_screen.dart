import 'package:material_ui/material_ui.dart';

import '../models/tus_models.dart';
import '../services/study_store.dart';
import '../services/tus_score_calculator.dart';
import '../theme/app_theme.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key, required this.store});

  final StudyStore store;

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  int _ttbtCorrect = 62;
  int _ttbtWrong = 16;
  int _ktbtCorrect = 68;
  int _ktbtWrong = 16;
  bool _applyPenalty = false;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final score = TusScoreCalculator.calculate(
      ttbtCorrect: _ttbtCorrect,
      ttbtWrong: _ttbtWrong,
      ktbtCorrect: _ktbtCorrect,
      ktbtWrong: _ktbtWrong,
      applyFivePercentPenalty: _applyPenalty,
    );

    final elimRate = widget.store.eliminationAccuracyRate;
    final elimCount = widget.store.eliminationAttemptCount;
    final autopsy = widget.store.autopsyDistribution;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
      children: [
        // Score & Rank Compass
        Text(
          '2026/2 Puan & Sıralama Pusulası',
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 8),

        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Live Score Output Header
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.teal.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                        color: AppColors.teal.withValues(alpha: 0.35)),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: _ScoreMetric(
                              label: 'K Puanı (0,4/0,6)',
                              value: score.kScore.toStringAsFixed(2),
                              accent: AppColors.teal,
                            ),
                          ),
                          Expanded(
                            child: _ScoreMetric(
                              label: 'T Puanı (0,6/0,4)',
                              value: score.tScore.toStringAsFixed(2),
                              accent: AppColors.indigo,
                            ),
                          ),
                          Expanded(
                            child: _ScoreMetric(
                              label: 'Tahmini Sıra',
                              value: '~${score.estimatedRank}',
                              accent: AppColors.amber,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Icon(
                            score.passedThreshold
                                ? Icons.verified_rounded
                                : Icons.error_outline_rounded,
                            size: 16,
                            color: score.passedThreshold
                                ? AppColors.emerald
                                : AppColors.coral,
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              score.unlockedBand,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),

                // TTBT Sliders
                _SectionNetHeader(
                  title: 'Temel Tıp Bilimleri (100 soru)',
                  net: score.ttbtNet,
                ),
                _IntSliderRow(
                  label: 'Doğru',
                  value: _ttbtCorrect,
                  max: 100 - _ttbtWrong,
                  color: AppColors.emerald,
                  onChanged: (v) => setState(() => _ttbtCorrect = v),
                ),
                _IntSliderRow(
                  label: 'Yanlış',
                  value: _ttbtWrong,
                  max: 100 - _ttbtCorrect,
                  color: AppColors.coral,
                  onChanged: (v) => setState(() => _ttbtWrong = v),
                ),
                const Divider(height: 20),

                // KTBT Sliders
                _SectionNetHeader(
                  title: 'Klinik Tıp Bilimleri (100 soru)',
                  net: score.ktbtNet,
                ),
                _IntSliderRow(
                  label: 'Doğru',
                  value: _ktbtCorrect,
                  max: 100 - _ktbtWrong,
                  color: AppColors.emerald,
                  onChanged: (v) => setState(() => _ktbtCorrect = v),
                ),
                _IntSliderRow(
                  label: 'Yanlış',
                  value: _ktbtWrong,
                  max: 100 - _ktbtCorrect,
                  color: AppColors.coral,
                  onChanged: (v) => setState(() => _ktbtWrong = v),
                ),

                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text(
                    '%5 Puan Kesintisi Uygula',
                    style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600),
                  ),
                  subtitle: const Text(
                    'Asistanlıkta giriş / istifa sonrası ilk sınav (× 0,95)',
                    style: TextStyle(fontSize: 11.5),
                  ),
                  value: _applyPenalty,
                  onChanged: (v) => setState(() => _applyPenalty = v),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),

        // Elimination Calibration Analytics
        Text(
          'Eleme Kalibrasyonu & Hata Otopsisi',
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 8),

        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.strikethrough_s_rounded,
                        color: AppColors.sky, size: 20),
                    SizedBox(width: 8),
                    Text(
                      'Eleme Kalibrasyonu (4 Yanlış = 1 Doğru)',
                      style:
                          TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                if (elimRate == null)
                  Text(
                    'Sorular sekmesinde en az 2 şıkkın üstünü çizerek (✕) çözüm yaptığında burada isabet oranın ve işaretle/boş bırak tavsiyen hesaplanır.',
                    style: TextStyle(
                      fontSize: 12.5,
                      height: 1.4,
                      color: cs.onSurface.withValues(alpha: 0.72),
                    ),
                  )
                else
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '2+ şık elediğin $elimCount soruda isabet oranın: %${(elimRate * 100).round()}',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: AppColors.sky,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        elimRate >= 0.30
                            ? 'Beklenen değer pozitif (+): 2 şık elediğin sorularda işaretlemek netini artırıyor.'
                            : 'Dikkat: %20 kırılım sınırına yakınsın — çeldirici açıklamalarını incele ve emin olmadan işaretleme.',
                        style: const TextStyle(fontSize: 12.5, height: 1.4),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),

        // 4D Error Autopsy Bars
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.biotech_rounded,
                        color: AppColors.coral, size: 20),
                    SizedBox(width: 8),
                    Text(
                      '4 Boyutlu Hata Otopsisi Dağılımı',
                      style:
                          TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ...ErrorAutopsyType.values.map((t) {
                  final count = autopsy[t] ?? 0;
                  final total =
                      autopsy.values.fold<int>(0, (sum, v) => sum + v);
                  final ratio = total == 0 ? 0.0 : count / total;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(t.label,
                                style: const TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w600)),
                            Text('$count',
                                style: const TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w800)),
                          ],
                        ),
                        const SizedBox(height: 4),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: LinearProgressIndicator(
                            value: ratio,
                            minHeight: 7,
                            backgroundColor:
                                cs.onSurface.withValues(alpha: 0.08),
                            valueColor: const AlwaysStoppedAnimation<Color>(
                                AppColors.coral),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),

        // Reset All Progress
        OutlinedButton.icon(
          onPressed: () async {
            final confirmed = await showDialog<bool>(
              context: context,
              builder: (ctx) => AlertDialog(
                title: const Text('İlerlemeyi Sıfırla'),
                content: const Text(
                  'Tüm çözülen sorular, FSRS kart tekrarları ve hata otopsisi kayıtları silinecek. Emin misin?',
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(ctx, false),
                    child: const Text('Vazgeç'),
                  ),
                  FilledButton(
                    onPressed: () => Navigator.pop(ctx, true),
                    child: const Text('Sıfırla'),
                  ),
                ],
              ),
            );
            if (confirmed == true) {
              await widget.store.resetAllProgress();
            }
          },
          icon: const Icon(Icons.restart_alt_rounded),
          label: const Text('Tüm Çalışma Verilerini Sıfırla'),
        ),
      ],
    );
  }
}

class _ScoreMetric extends StatelessWidget {
  const _ScoreMetric({
    required this.label,
    required this.value,
    required this.accent,
  });

  final String label;
  final String value;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.w900,
            color: accent,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}

class _SectionNetHeader extends StatelessWidget {
  const _SectionNetHeader({required this.title, required this.net});

  final String title;
  final double net;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
        Text(
          '${net.toStringAsFixed(2)} Net',
          style: const TextStyle(
            fontWeight: FontWeight.w800,
            color: AppColors.teal,
            fontSize: 13.5,
          ),
        ),
      ],
    );
  }
}

class _IntSliderRow extends StatelessWidget {
  const _IntSliderRow({
    required this.label,
    required this.value,
    required this.max,
    required this.color,
    required this.onChanged,
  });

  final String label;
  final int value;
  final int max;
  final Color color;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final safeMax = max < 1 ? 1 : max;
    return Row(
      children: [
        SizedBox(
          width: 50,
          child: Text(label,
              style: TextStyle(
                  fontSize: 12, fontWeight: FontWeight.w700, color: color)),
        ),
        Expanded(
          child: Slider(
            value: value.clamp(0, safeMax).toDouble(),
            min: 0,
            max: safeMax.toDouble(),
            activeColor: color,
            onChanged: (v) => onChanged(v.round()),
          ),
        ),
        SizedBox(
          width: 32,
          child: Text(
            '$value',
            textAlign: TextAlign.right,
            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
          ),
        ),
      ],
    );
  }
}
