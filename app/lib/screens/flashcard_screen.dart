import 'package:material_ui/material_ui.dart';

import '../models/tus_models.dart';
import '../services/study_store.dart';
import '../theme/app_theme.dart';

enum CardFilter {
  due('Vadesi Gelenler'),
  all('Tümü'),
  ttbt('TTBT'),
  ktbt('KTBT'),
  vault('2026 Fark Kasası');

  const CardFilter(this.label);
  final String label;
}

class FlashcardScreen extends StatefulWidget {
  const FlashcardScreen({
    super.key,
    required this.store,
    this.initialBranch,
    this.filterRequestId = 0,
  });

  final StudyStore store;
  final String? initialBranch;
  final int filterRequestId;

  @override
  State<FlashcardScreen> createState() => _FlashcardScreenState();
}

class _FlashcardScreenState extends State<FlashcardScreen> {
  CardFilter _filter = CardFilter.all;
  String? _branchFilter;
  int _index = 0;
  bool _showBack = false;

  @override
  void initState() {
    super.initState();
    _branchFilter = widget.initialBranch;
  }

  @override
  void didUpdateWidget(covariant FlashcardScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialBranch != widget.initialBranch ||
        oldWidget.filterRequestId != widget.filterRequestId) {
      setState(() {
        _filter = CardFilter.all;
        _branchFilter = widget.initialBranch;
        _index = 0;
        _showBack = false;
      });
    }
  }

  List<FlashcardItem> _baseFilteredCards() {
    final all = widget.store.flashcards;
    final now = DateTime.now();
    return switch (_filter) {
      CardFilter.all => all,
      CardFilter.due => all.where((c) {
          final r = widget.store.cardReviews[c.id];
          return r == null || r.isDue(now);
        }).toList(),
      CardFilter.ttbt => all.where((c) => c.session == 'TTBT').toList(),
      CardFilter.ktbt => all.where((c) => c.session == 'KTBT').toList(),
      CardFilter.vault => all
          .where((c) =>
              c.category.contains('2026') || c.frequencyTag.contains('2026'))
          .toList(),
    };
  }

  List<String> _availableBranches(List<FlashcardItem> base) {
    final map = <String, String>{};
    for (final c in base) {
      map.putIfAbsent(c.branch, () => c.session);
    }
    final list = map.keys.toList();
    list.sort((a, b) {
      final sA = map[a] == 'TTBT' ? 0 : 1;
      final sB = map[b] == 'TTBT' ? 0 : 1;
      if (sA != sB) return sA.compareTo(sB);
      return a.compareTo(b);
    });
    return list;
  }

  List<FlashcardItem> _filteredCards() {
    final base = _baseFilteredCards();
    if (_branchFilter == null) return base;
    return base.where((c) => c.branch == _branchFilter).toList();
  }

  Future<void> _rateCard(
    FlashcardItem card,
    FsrsRating rating,
    int totalLen,
  ) async {
    await widget.store.rateFlashcard(card.id, rating);
    if (!mounted) return;
    setState(() {
      _showBack = false;
      if (_filter != CardFilter.due) {
        _index = (_index + 1) % totalLen;
      } else {
        _index = 0;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final baseCards = _baseFilteredCards();
    final branches = _availableBranches(baseCards);
    final cards = _filteredCards();
    final cs = Theme.of(context).colorScheme;

    return Column(
      children: [
        // Filter chips
        SizedBox(
          height: 46,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            children: CardFilter.values.map((f) {
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(f.label),
                  selected: _filter == f,
                  onSelected: (_) => setState(() {
                    _filter = f;
                    final nextBase = _baseFilteredCards();
                    if (_branchFilter != null &&
                        !nextBase.any((c) => c.branch == _branchFilter)) {
                      _branchFilter = null;
                    }
                    _index = 0;
                    _showBack = false;
                  }),
                ),
              );
            }).toList(),
          ),
        ),

        // Branch filter chips
        SizedBox(
          height: 44,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 6),
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text('Tüm Branşlar (${baseCards.length})',
                      style: const TextStyle(fontSize: 12)),
                  selected: _branchFilter == null,
                  visualDensity: VisualDensity.compact,
                  onSelected: (_) => setState(() {
                    _branchFilter = null;
                    _index = 0;
                    _showBack = false;
                  }),
                ),
              ),
              ...branches.map((branch) {
                final count =
                    baseCards.where((c) => c.branch == branch).length;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text('$branch ($count)',
                        style: const TextStyle(fontSize: 12)),
                    selected: _branchFilter == branch,
                    visualDensity: VisualDensity.compact,
                    onSelected: (_) => setState(() {
                      _branchFilter = _branchFilter == branch ? null : branch;
                      _index = 0;
                      _showBack = false;
                    }),
                  ),
                );
              }),
            ],
          ),
        ),

        if (cards.isEmpty)
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.task_alt_rounded,
                        size: 56, color: AppColors.emerald),
                    const SizedBox(height: 12),
                    Text(
                      _branchFilter != null
                          ? '$_branchFilter için bekleyen kart kalmadı!'
                          : 'Bugünkü tüm FSRS tekrarların bitti!',
                      style: const TextStyle(
                          fontSize: 17, fontWeight: FontWeight.w700),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Unutma eğrisine göre zamanı geldiğinde kartlar otomatik geri dönecek.',
                      textAlign: TextAlign.center,
                      style:
                          TextStyle(color: cs.onSurface.withValues(alpha: 0.7)),
                    ),
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: () => setState(() {
                        _filter = CardFilter.all;
                        _branchFilter = null;
                        _index = 0;
                        _showBack = false;
                      }),
                      child: Text(
                        'Tüm ${widget.store.flashcards.length} Kartı Gör',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
        else ...[
          Expanded(
            child: Builder(
              builder: (context) {
                final safeIdx = _index.clamp(0, cards.length - 1);
                final card = cards[safeIdx];
                final review = widget.store.cardReviews[card.id];

                return Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                  child: Column(
                    children: [
                      // Top progress + FSRS stability pill
                      Row(
                        children: [
                          Text(
                            'Kart ${safeIdx + 1} / ${cards.length}',
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                            ),
                          ),
                          const Spacer(),
                          if (review != null)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 9, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.emerald.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                'Tekrar: ${review.reps} • Stabilite: ${review.stabilityDays}g',
                                style: const TextStyle(
                                  color: AppColors.emerald,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            )
                          else
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 9, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.sky.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Text(
                                'Yeni Kart',
                                style: TextStyle(
                                  color: AppColors.sky,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 10),

                      // Interactive Flip Card
                      Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => _showBack = !_showBack),
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 240),
                            child: _showBack
                                ? _buildCardBack(card, cs)
                                : _buildCardFront(card, cs),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Action Area: Reveal or FSRS 4-Button Scheduler
                      if (!_showBack)
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton.icon(
                            onPressed: () => setState(() => _showBack = true),
                            style: FilledButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 15),
                            ),
                            icon: const Icon(Icons.flip_rounded),
                            label: const Text(
                              'Cevabı Göster',
                              style: TextStyle(
                                  fontSize: 15, fontWeight: FontWeight.w700),
                            ),
                          ),
                        )
                      else
                        Column(
                          children: [
                            Text(
                              'FSRS Akıllı Tekrar — Ne kadar kolay hatırladın?',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: cs.onSurface.withValues(alpha: 0.7),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: FsrsRating.values.map((r) {
                                final color = switch (r) {
                                  FsrsRating.again => AppColors.coral,
                                  FsrsRating.hard => AppColors.amber,
                                  FsrsRating.good => AppColors.teal,
                                  FsrsRating.easy => AppColors.emerald,
                                };
                                return Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 3),
                                    child: ElevatedButton(
                                      onPressed: () =>
                                          _rateCard(card, r, cards.length),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                            color.withValues(alpha: 0.16),
                                        foregroundColor: color,
                                        elevation: 0,
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 11, horizontal: 4),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          side: BorderSide(
                                              color:
                                                  color.withValues(alpha: 0.4)),
                                        ),
                                      ),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            r.label,
                                            style: const TextStyle(
                                              fontWeight: FontWeight.w800,
                                              fontSize: 12.5,
                                            ),
                                          ),
                                          Text(
                                            r.hint,
                                            style: const TextStyle(
                                              fontSize: 10.5,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ],
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildCardFront(FlashcardItem card, ColorScheme cs) {
    return Card(
      key: ValueKey('front_${card.id}'),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                _Pill(
                  text: '${card.session} • ${card.branch}',
                  color: AppColors.indigo,
                ),
                _Pill(text: card.category, color: AppColors.teal),
                _Pill(text: card.frequencyTag, color: AppColors.amber),
              ],
            ),
            const Spacer(),
            Text(
              card.front,
              style: const TextStyle(
                fontSize: 18,
                height: 1.5,
                fontWeight: FontWeight.w700,
              ),
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.touch_app_rounded,
                    size: 16, color: cs.onSurface.withValues(alpha: 0.5)),
                const SizedBox(width: 6),
                Text(
                  'Karta dokunarak cevabı çevir',
                  style: TextStyle(
                    fontSize: 12,
                    color: cs.onSurface.withValues(alpha: 0.55),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardBack(FlashcardItem card, ColorScheme cs) {
    return Card(
      key: ValueKey('back_${card.id}'),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.check_circle_rounded,
                      color: AppColors.emerald, size: 18),
                  SizedBox(width: 6),
                  Text(
                    'Yüksek Getirili Cevap',
                    style: TextStyle(
                      color: AppColors.emerald,
                      fontWeight: FontWeight.w800,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                card.back,
                style: const TextStyle(
                  fontSize: 15.5,
                  height: 1.55,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.amber.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.compare_arrows_rounded,
                        color: AppColors.amber, size: 18),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Ayırıcı / Tuzak İpucu: ${card.comparisonTip}',
                        style: const TextStyle(fontSize: 13, height: 1.4),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Kaynak: ${card.reference}',
                style: TextStyle(
                  fontSize: 11.5,
                  fontStyle: FontStyle.italic,
                  color: cs.onSurface.withValues(alpha: 0.65),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.text, required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
