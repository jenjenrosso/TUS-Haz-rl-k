import 'package:material_ui/material_ui.dart';

import '../models/tus_models.dart';
import '../services/study_store.dart';
import '../theme/app_theme.dart';

class TrueFalseScreen extends StatefulWidget {
  const TrueFalseScreen({super.key, required this.store});

  final StudyStore store;

  @override
  State<TrueFalseScreen> createState() => _TrueFalseScreenState();
}

class _TrueFalseScreenState extends State<TrueFalseScreen> {
  String _sessionFilter = 'ALL'; // ALL, TTBT, KTBT
  int _index = 0;
  bool? _selectedAnswer;
  int _currentStreak = 0;

  List<TrueFalseItem> _items() {
    final all = widget.store.trueFalses;
    if (_sessionFilter == 'ALL') return all;
    return all.where((e) => e.session == _sessionFilter).toList();
  }

  Future<void> _answer(TrueFalseItem item, bool userChoice) async {
    if (_selectedAnswer != null) return;
    final isCorrect = userChoice == item.isTrue;
    final nextStreak = isCorrect ? _currentStreak + 1 : 0;
    setState(() {
      _selectedAnswer = userChoice;
      _currentStreak = nextStreak;
    });
    await widget.store.recordTrueFalse(
      itemId: item.id,
      isCorrect: isCorrect,
      currentStreak: nextStreak,
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = _items();
    final cs = Theme.of(context).colorScheme;
    final safeIdx = _index.clamp(0, items.length - 1);
    final item = items[safeIdx];
    final answered = _selectedAnswer != null;
    final isCorrect = answered && _selectedAnswer == item.isTrue;

    return Column(
      children: [
        // Top Filter + Live Combo Strip
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
          child: Row(
            children: [
              ChoiceChip(
                label: const Text('Tümü (20)'),
                selected: _sessionFilter == 'ALL',
                onSelected: (_) => setState(() {
                  _sessionFilter = 'ALL';
                  _index = 0;
                  _selectedAnswer = null;
                }),
              ),
              const SizedBox(width: 6),
              ChoiceChip(
                label: const Text('TTBT'),
                selected: _sessionFilter == 'TTBT',
                onSelected: (_) => setState(() {
                  _sessionFilter = 'TTBT';
                  _index = 0;
                  _selectedAnswer = null;
                }),
              ),
              const SizedBox(width: 6),
              ChoiceChip(
                label: const Text('KTBT'),
                selected: _sessionFilter == 'KTBT',
                onSelected: (_) => setState(() {
                  _sessionFilter = 'KTBT';
                  _index = 0;
                  _selectedAnswer = null;
                }),
              ),
              const Spacer(),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.amber.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.local_fire_department_rounded,
                        size: 16, color: AppColors.amber),
                    const SizedBox(width: 4),
                    Text(
                      '$_currentStreak',
                      style: const TextStyle(
                        color: AppColors.amber,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'İfade ${safeIdx + 1} / ${items.length}',
                    style: const TextStyle(
                        fontWeight: FontWeight.w700, fontSize: 13),
                  ),
                  Text(
                    'Rekor Seri: ${widget.store.bestTfStreak}',
                    style: TextStyle(
                      fontSize: 12,
                      color: cs.onSurface.withValues(alpha: 0.65),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // Main Statement Card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: (item.session == 'TTBT'
                                  ? AppColors.indigo
                                  : AppColors.teal)
                              .withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          '${item.session} • ${item.branch}',
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: item.session == 'TTBT'
                                ? AppColors.indigo
                                : AppColors.teal,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        item.statement,
                        style: const TextStyle(
                          fontSize: 17.5,
                          height: 1.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),

              // Instant Feedback Card
              if (answered)
                Card(
                  color: (isCorrect ? AppColors.emerald : AppColors.coral)
                      .withValues(alpha: 0.12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(
                      color: (isCorrect ? AppColors.emerald : AppColors.coral)
                          .withValues(alpha: 0.5),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              isCorrect
                                  ? Icons.check_circle_rounded
                                  : Icons.cancel_rounded,
                              color: isCorrect
                                  ? AppColors.emerald
                                  : AppColors.coral,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              isCorrect
                                  ? 'Doğru Bildin!'
                                  : 'Tuzak Yakaladı!',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                                color: isCorrect
                                    ? AppColors.emerald
                                    : AppColors.coral,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          item.explanation,
                          style: const TextStyle(fontSize: 14, height: 1.45),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Kaynak: ${item.reference}',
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
            ],
          ),
        ),

        // Thumb-Zone Action Buttons
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 6, 16, 16),
          child: !answered
              ? Row(
                  children: [
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: () => _answer(item, false),
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.coral,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        icon: const Icon(Icons.close_rounded),
                        label: const Text(
                          'YANLIŞ',
                          style: TextStyle(
                              fontSize: 15, fontWeight: FontWeight.w800),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: () => _answer(item, true),
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.emerald,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        icon: const Icon(Icons.check_rounded),
                        label: const Text(
                          'DOĞRU',
                          style: TextStyle(
                              fontSize: 15, fontWeight: FontWeight.w800),
                        ),
                      ),
                    ),
                  ],
                )
              : SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () => setState(() {
                      _index = (safeIdx + 1) % items.length;
                      _selectedAnswer = null;
                    }),
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                    icon: const Icon(Icons.arrow_forward_rounded),
                    label: Text(
                      safeIdx < items.length - 1
                          ? 'Sonraki İfade'
                          : 'Başa Dön ve Tekrarla',
                      style: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
        ),
      ],
    );
  }
}
