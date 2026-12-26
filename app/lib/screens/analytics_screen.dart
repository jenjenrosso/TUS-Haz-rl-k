import 'package:material_ui/material_ui.dart';

import '../models/tus_models.dart';
import '../services/study_store.dart';
import '../services/tus_score_calculator.dart';
import '../theme/app_theme.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({
    super.key,
    required this.store,
    required this.onOpenNotes,
    required this.onSolveBranchMcqs,
  });

  final StudyStore store;
  final void Function({String? branch, String? subtopic}) onOpenNotes;
  final void Function({required String branch, required bool wrongPoolOnly})
      onSolveBranchMcqs;

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  int _ttbtCorrect = 62;
  int _ttbtWrong = 16;
  int _ktbtCorrect = 68;
  int _ktbtWrong = 16;
  bool _applyPenalty = false;
  bool _weakOnly = false;

  Color _tierColor(PerformanceTier tier) => switch (tier) {
        PerformanceTier.strong => AppColors.emerald,
        PerformanceTier.developing => AppColors.amber,
        PerformanceTier.weak => AppColors.coral,
      };

  String _formatAvgTime(double? avgSeconds) {
    if (avgSeconds == null) return '—';
    return '${avgSeconds.round()} sn';
  }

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

    final allPerformances = widget.store.branchPerformances;
    final displayedPerformances = _weakOnly
        ? allPerformances.where((b) => b.isWeak).toList()
        : allPerformances;
    final strongest = widget.store.strongestBranch;
    final weakest = widget.store.weakestBranch;
    final totalQuiz = widget.store.totalQuizAnsweredCount;
    final overallAcc = widget.store.overallQuizAccuracy;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
      children: [
        // Personal Strong/Weak Performance Summary Banner
        _buildSummaryBanner(
          strongest: strongest,
          weakest: weakest,
          branchCount: allPerformances.length,
          totalQuiz: totalQuiz,
          overallAcc: overallAcc,
        ),
        const SizedBox(height: 16),

        // Branch & Subtopic Report Card (Branş & Alt Konu Karnesi)
        Row(
          children: [
            Expanded(
              child: Text(
                'Branş & Alt Konu Karnesi',
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
            ),
            if (allPerformances.isNotEmpty)
              FilterChip(
                label: const Text('Zayıf (<%75)',
                    style: TextStyle(fontSize: 11.5)),
                selected: _weakOnly,
                visualDensity: VisualDensity.compact,
                onSelected: (v) => setState(() => _weakOnly = v),
              ),
          ],
        ),
        const SizedBox(height: 8),

        if (allPerformances.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.brandGold.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.analytics_outlined,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? AppColors.brandGold
                          : AppColors.brandNavy,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Sorular veya D / Y sekmesinde çözüm yaptığında her branş ve alt konu için Doğru, Yanlış, Başarı % ve Ortalama Süre karnesi burada otomatik oluşur.',
                      style: TextStyle(
                        fontSize: 12.5,
                        height: 1.4,
                        color: cs.onSurface.withValues(alpha: 0.74),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )
        else ...[
          // Legend
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Wrap(
              spacing: 12,
              runSpacing: 4,
              children: const [
                _LegendDot(color: AppColors.emerald, label: '≥%75 Güçlü'),
                _LegendDot(color: AppColors.amber, label: '%50–74 Gelişmeli'),
                _LegendDot(color: AppColors.coral, label: '<%50 Kritik Zayıf'),
              ],
            ),
          ),
          if (displayedPerformances.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    const Icon(Icons.verified_rounded,
                        color: AppColors.emerald, size: 22),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Text(
                        'Harika! Çözdüğün tüm branşlarda %75 ve üzerindesin.',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            ...displayedPerformances.map(
              (bp) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _buildBranchPerformanceCard(bp, cs),
              ),
            ),
        ],
        const SizedBox(height: 18),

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
                    Expanded(
                      child: Text(
                        'Eleme Kalibrasyonu (4 Yanlış = 1 Doğru)',
                        style: TextStyle(
                            fontWeight: FontWeight.w700, fontSize: 14),
                      ),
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
                  'Tüm çözülen sorular, FSRS kart tekrarları, okunan föyler ve hata otopsisi kayıtları silinecek. Emin misin?',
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

  Widget _buildSummaryBanner({
    required BranchPerformance? strongest,
    required BranchPerformance? weakest,
    required int branchCount,
    required int totalQuiz,
    required double? overallAcc,
  }) {
    String headline;
    if (strongest == null || weakest == null) {
      headline =
          'Henüz branş analizi için soru çözülmedi — ilk çözümlerden sonra en güçlü ve en kritik alanların burada özetlenecek.';
    } else if (branchCount >= 2 && strongest.branch != weakest.branch) {
      headline =
          'En güçlü alanın: ${strongest.branch} (%${strongest.accuracyPercent}) · En kritik alanın: ${weakest.branch} (%${weakest.accuracyPercent})';
    } else if (branchCount >= 2) {
      headline =
          '$branchCount branşta eşit başarı (%${strongest.accuracyPercent}) · Daha fazla soru çözdükçe güçlü ve kritik alanların ayrışır.';
    } else if (weakest.isWeak) {
      headline =
          'En kritik alanın: ${weakest.branch} (%${weakest.accuracyPercent}) · Farklı branşlardan soru çözdükçe karşılaştırma genişler.';
    } else {
      headline =
          'En güçlü alanın: ${strongest.branch} (%${strongest.accuracyPercent}) · Farklı branşlardan soru çözdükçe karşılaştırma genişler.';
    }

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.brandNavy,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppColors.brandGold.withValues(alpha: 0.4),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.brandGold.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  'KİŞİSEL PERFORMANS ÖZETİ',
                  style: TextStyle(
                    color: AppColors.brandGold,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.4,
                  ),
                ),
              ),
              const Spacer(),
              if (overallAcc != null)
                Text(
                  '$totalQuiz yanıt • %${(overallAcc * 100).round()}',
                  style: const TextStyle(
                    color: AppColors.brandIvory,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            headline,
            style: const TextStyle(
              color: AppColors.brandIvory,
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
              height: 1.38,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBranchPerformanceCard(BranchPerformance bp, ColorScheme cs) {
    final color = _tierColor(bp.tier);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final hasWrongMcqs = bp.mcqWrongCount > 0;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        bp.branch,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${bp.session} • ${bp.mcqTotalCount} MCQ + ${bp.tfTotalCount} D/Y',
                        style: TextStyle(
                          fontSize: 11.5,
                          color: cs.onSurface.withValues(alpha: 0.65),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: color.withValues(alpha: 0.45)),
                  ),
                  child: Text(
                    '${bp.tier.label} • %${bp.accuracyPercent}',
                    style: TextStyle(
                      color: color,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: bp.accuracy.clamp(0.0, 1.0),
                minHeight: 7,
                backgroundColor: cs.onSurface.withValues(alpha: 0.08),
                valueColor: AlwaysStoppedAnimation<Color>(color),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                _MiniStat(
                    label: 'Doğru',
                    value: '${bp.correctCount}',
                    color: AppColors.emerald),
                _MiniStat(
                    label: 'Yanlış',
                    value: '${bp.wrongCount}',
                    color: AppColors.coral),
                _MiniStat(
                    label: 'Başarı',
                    value: '%${bp.accuracyPercent}',
                    color: color),
                _MiniStat(
                    label: 'Ort. Süre',
                    value: _formatAvgTime(bp.avgSeconds),
                    color: AppColors.sky),
              ],
            ),

            // Subtopic Breakdown
            if (bp.subtopics.isNotEmpty) ...[
              const Divider(height: 18),
              ...bp.subtopics.map((sp) {
                final spColor = _tierColor(sp.tier);
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: spColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              sp.subtopic,
                              style: const TextStyle(
                                fontSize: 12.2,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              '${sp.correctCount}D / ${sp.wrongCount}Y • Ort: ${_formatAvgTime(sp.avgSeconds)}',
                              style: TextStyle(
                                fontSize: 11,
                                color: cs.onSurface.withValues(alpha: 0.65),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        '%${sp.accuracyPercent}',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w800,
                          color: spColor,
                        ),
                      ),
                      if (sp.isWeak) ...[
                        const SizedBox(width: 6),
                        IconButton(
                          tooltip: 'Özeti Oku',
                          visualDensity: VisualDensity.compact,
                          onPressed: () => widget.onOpenNotes(
                            branch: sp.branch,
                            subtopic: sp.subtopic,
                          ),
                          icon: Icon(
                            Icons.menu_book_rounded,
                            size: 18,
                            color: isDark
                                ? AppColors.brandGold
                                : AppColors.brandNavy,
                          ),
                        ),
                      ],
                    ],
                  ),
                );
              }),
            ],

            // Quick Actions on Weak Branches (and subtle summary link on strong)
            if (bp.isWeak) ...[
              const SizedBox(height: 6),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  OutlinedButton.icon(
                    onPressed: () => widget.onOpenNotes(
                      branch: bp.branch,
                      subtopic: bp.subtopics.isNotEmpty
                          ? bp.subtopics.first.subtopic
                          : null,
                    ),
                    style: OutlinedButton.styleFrom(
                      visualDensity: VisualDensity.compact,
                      foregroundColor:
                          isDark ? AppColors.brandGold : AppColors.brandNavy,
                      side: BorderSide(
                        color: (isDark
                                ? AppColors.brandGold
                                : AppColors.brandNavy)
                            .withValues(alpha: 0.5),
                      ),
                    ),
                    icon: const Icon(Icons.menu_book_rounded, size: 16),
                    label: const Text(
                      'Özeti Oku',
                      style:
                          TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                    ),
                  ),
                  FilledButton.icon(
                    onPressed: () => widget.onSolveBranchMcqs(
                      branch: bp.branch,
                      wrongPoolOnly: hasWrongMcqs,
                    ),
                    style: FilledButton.styleFrom(
                      visualDensity: VisualDensity.compact,
                      backgroundColor: AppColors.coral,
                      foregroundColor: Colors.white,
                    ),
                    icon: const Icon(Icons.bolt_rounded, size: 16),
                    label: const Text(
                      'Zayıf Soruları Çöz',
                      style:
                          TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
            ] else ...[
              const SizedBox(height: 4),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  onPressed: () => widget.onOpenNotes(branch: bp.branch),
                  style: TextButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                  ),
                  icon: const Icon(Icons.menu_book_rounded, size: 15),
                  label: const Text(
                    'Özeti Oku',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 5),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.72),
          ),
        ),
      ],
    );
  }
}

class _MiniStat extends StatelessWidget {
  const _MiniStat({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: 10.5,
              color: cs.onSurface.withValues(alpha: 0.65),
            ),
          ),
        ],
      ),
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
