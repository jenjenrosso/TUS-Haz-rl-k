import 'package:material_ui/material_ui.dart';

import '../services/study_store.dart';
import '../theme/app_theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.store,
    required this.onNavigateTab,
    required this.onOpenNotes,
  });

  final StudyStore store;
  final void Function(int tabIndex, {bool wrongPoolOnly, String? branch})
      onNavigateTab;
  final void Function({String? branch}) onOpenNotes;

  int _daysUntilTus2027() {
    final target = DateTime(2027, 3, 27);
    final diff = target.difference(DateTime.now()).inDays;
    return diff < 0 ? 0 : diff;
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final daysLeft = _daysUntilTus2027();
    final solved = store.totalSolvedToday;
    final totalItems = store.totalStudyItems;
    final progress =
        totalItems == 0 ? 0.0 : (solved / totalItems).clamp(0.0, 1.0);
    final wrongCount = store.wrongPoolQuestions.length;
    final readNotes = store.readNotesCount;
    final totalNotes = store.studyNotes.length;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
      children: [
        // Hero Countdown & Offline Status Banner
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: const LinearGradient(
              colors: [Color(0xFF0F766E), Color(0xFF1E3A8A)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.offline_bolt_rounded,
                            size: 14, color: Colors.white),
                        SizedBox(width: 4),
                        Text(
                          '%100 OFFLINE • NÖBET UYUMLU',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  Text(
                    'v1.3 • Faz 2',
                    style: TextStyle(
                      color: AppColors.brandGold.withValues(alpha: 0.95),
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '2027-TUS 1. Dönem',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.85),
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '$daysLeft Gün Kaldı',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.w800,
                            height: 1.1,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '27 Mart 2027 • 100+100 Soru • 135+135 dk',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.8),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  FilledButton.tonalIcon(
                    onPressed: () => onNavigateTab(3),
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF0F766E),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 10),
                    ),
                    icon: const Icon(Icons.bolt_rounded, size: 18),
                    label: const Text(
                      'Nöbet Sprinti',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Genel Çalışma İlerlemesi ($solved / $totalItems öğe)',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.9),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    '%${(progress * 100).round()}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 7,
                  backgroundColor: Colors.white.withValues(alpha: 0.2),
                  valueColor:
                      const AlwaysStoppedAnimation<Color>(Color(0xFF5EEAD4)),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Quick Metrics Row
        Row(
          children: [
            Expanded(
              child: _StatMiniCard(
                icon: Icons.check_circle_outline_rounded,
                color: AppColors.emerald,
                label: 'Soru Doğrusu',
                value: '${store.mcqCorrectCount}/${store.mcqAttempts.length}',
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _StatMiniCard(
                icon: Icons.style_outlined,
                color: AppColors.sky,
                label: 'Bekleyen Kart',
                value: '${store.dueFlashcardsCount}',
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _StatMiniCard(
                icon: Icons.local_fire_department_rounded,
                color: AppColors.amber,
                label: 'En İyi D/Y Seri',
                value: '${store.bestTfStreak}',
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),

        Text(
          'Çalışma Modülleri',
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 10),

        _ModuleTile(
          icon: Icons.menu_book_rounded,
          accent: Theme.of(context).brightness == Brightness.dark
              ? AppColors.brandGold
              : AppColors.brandNavy,
          title: 'Hap Föyler (Kısa Özet Notlar)',
          subtitle:
              '${store.noteBranches.length} TUS branşı • 1–2 dk özet, sık karıştırılanlar & tuzak kutuları',
          badge: '$readNotes/$totalNotes okundu',
          onTap: () => onOpenNotes(),
        ),
        const SizedBox(height: 10),

        _ModuleTile(
          icon: Icons.quiz_rounded,
          accent: AppColors.teal,
          title: 'ÖSYM-2026 Vaka & Soru Bankası',
          subtitle:
              '${store.mcqs.length} özgün soru • Branş filtresi • Şık eleme & 4D Hata Otopsisi',
          badge: '${store.mcqAttempts.length}/${store.mcqs.length}',
          onTap: () => onNavigateTab(1),
        ),
        const SizedBox(height: 10),

        _ModuleTile(
          icon: Icons.layers_rounded,
          accent: AppColors.indigo,
          title: 'FSRS Akıllı Hazırlık Kartları',
          subtitle:
              '${store.flashcards.length} yüksek getirili kart • Skorlamalar, yeni ilaçlar & spotlar',
          badge: '${store.dueFlashcardsCount} bekliyor',
          onTap: () => onNavigateTab(2),
        ),
        const SizedBox(height: 10),

        _ModuleTile(
          icon: Icons.bolt_rounded,
          accent: AppColors.amber,
          title: 'Doğru / Yanlış Nöbet Sprinti',
          subtitle:
              '${store.trueFalses.length} tuzak ifade • 10 saniyelik hızlı refleks & kombo modu',
          badge: '${store.tfResults.length}/${store.trueFalses.length}',
          onTap: () => onNavigateTab(3),
        ),
        const SizedBox(height: 10),

        if (wrongCount > 0) ...[
          _ModuleTile(
            icon: Icons.healing_rounded,
            accent: AppColors.coral,
            title: 'Yanlış Havuzu Tekrarı',
            subtitle:
                'Yanlış yaptığın $wrongCount soruyu hata otopsisiyle kapat',
            badge: '$wrongCount soru',
            onTap: () => onNavigateTab(1, wrongPoolOnly: true),
          ),
          const SizedBox(height: 10),
        ],

        _ModuleTile(
          icon: Icons.calculate_rounded,
          accent: AppColors.emerald,
          title: 'Performans Karnesi & Puan Pusulası',
          subtitle:
              'Branş güçlü/zayıf analizi, 0,4/0,6 K/T puanı & %5 kesinti',
          badge: 'Karne',
          onTap: () => onNavigateTab(4),
        ),
        const SizedBox(height: 20),

        // 2026 Exam Blueprint Reminder Card
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.insights_rounded, size: 18, color: cs.primary),
                    const SizedBox(width: 8),
                    const Text(
                      'TUS 2026 Yüksek Getiri Özeti',
                      style:
                          TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  '• TTBT %72 kuralı: Biyokimya, Mikrobiyoloji, Patoloji ve Farmakoloji (18×4 = 72 soru).\n'
                  '• KTBT ağırlığı: Pediatri (25), Dahiliye (~24), Küçük Stajlar (~21), Genel Cerrahi (20), Kadın Doğum (10).\n'
                  '• K puanında 1 Klinik neti ≈ 1,8 Temel neti; ancak 4 yanlış 1 doğruyu götürür!',
                  style: TextStyle(
                    fontSize: 12.5,
                    height: 1.45,
                    color: cs.onSurface.withValues(alpha: 0.78),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Legal & Medical Disclaimer (Google Play Policy Compliant)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Text(
            'Bilgilendirme: Bu uygulama yalnızca TUS sınav hazırlığı amaçlı eğitim materyalleri sunar; tıbbi tanı, tedavi veya klinik karar destek aracı değildir. ÖSYM ile resmi bir bağı yoktur; tüm sorular ders kitapları temel alınarak özgün üretilmiştir.',
            style: TextStyle(
              fontSize: 11,
              height: 1.35,
              color: cs.onSurface.withValues(alpha: 0.55),
            ),
          ),
        ),
      ],
    );
  }
}

class _StatMiniCard extends StatelessWidget {
  const _StatMiniCard({
    required this.icon,
    required this.color,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final Color color;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11,
                color: cs.onSurface.withValues(alpha: 0.65),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ModuleTile extends StatelessWidget {
  const _ModuleTile({
    required this.icon,
    required this.accent,
    required this.title,
    required this.subtitle,
    required this.badge,
    required this.onTap,
  });

  final IconData icon;
  final Color accent;
  final String title;
  final String subtitle;
  final String badge;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: accent, size: 24),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            title,
                            style: const TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: accent.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            badge,
                            style: TextStyle(
                              color: accent,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 12,
                        height: 1.35,
                        color: cs.onSurface.withValues(alpha: 0.68),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              Icon(
                Icons.chevron_right_rounded,
                color: cs.onSurface.withValues(alpha: 0.4),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
