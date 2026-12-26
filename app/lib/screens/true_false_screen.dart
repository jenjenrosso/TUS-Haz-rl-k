import 'package:material_ui/material_ui.dart';

import '../models/tus_models.dart';
import '../services/study_store.dart';
import '../theme/app_theme.dart';

class TrueFalseScreen extends StatefulWidget {
  const TrueFalseScreen({
    super.key,
    required this.store,
    this.initialBranch,
    this.filterRequestId = 0,
  });

  final StudyStore store;
  final String? initialBranch;
  final int filterRequestId;

  @override
  State<TrueFalseScreen> createState() => _TrueFalseScreenState();
}

class _TrueFalseScreenState extends State<TrueFalseScreen> {
  String _sessionFilter = 'ALL'; // ALL, TTBT, KTBT
  String? _branchFilter;
  int _index = 0;
  bool? _selectedAnswer;
  int _currentStreak = 0;
  final Stopwatch _itemStopwatch = Stopwatch();

  @override
  void initState() {
    super.initState();
    _branchFilter = widget.initialBranch;
    _restartStopwatch();
  }

  @override
  void didUpdateWidget(covariant TrueFalseScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialBranch != widget.initialBranch ||
        oldWidget.filterRequestId != widget.filterRequestId) {
      setState(() {
        _sessionFilter = 'ALL';
        _branchFilter = widget.initialBranch;
        _index = 0;
        _selectedAnswer = null;
        _restartStopwatch();
      });
    }
  }

  void _restartStopwatch() {
    _itemStopwatch
      ..reset()
      ..start();
  }

  List<TrueFalseItem> _baseItems() {
    final all = widget.store.trueFalses;
    if (_sessionFilter == 'ALL') return all;
    return all.where((e) => e.session == _sessionFilter).toList();
  }

  List<String> _availableBranches(List<TrueFalseItem> base) {
    final map = <String, String>{};
    for (final t in base) {
      map.putIfAbsent(t.branch, () => t.session);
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

  List<TrueFalseItem> _items() {
    final base = _baseItems();
    if (_branchFilter == null) return base;
    return base.where((e) => e.branch == _branchFilter).toList();
  }

  Future<void> _answer(TrueFalseItem item, bool userChoice) async {
    if (_selectedAnswer != null) return;
    _itemStopwatch.stop();
    final elapsedSec = _itemStopwatch.elapsed.inSeconds.clamp(1, 300);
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
      secondsSpent: elapsedSec,
    );
  }

  @override
  Widget build(BuildContext context) {
    final baseItems = _baseItems();
    final branches = _availableBranches(baseItems);
    final items = _items();
    final cs = Theme.of(context).colorScheme;

    Widget buildFilterHeader() {
      return Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: Row(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        ChoiceChip(
                          label: Text(
                              'Tümü (${widget.store.trueFalses.length})'),
                          selected: _sessionFilter == 'ALL',
                          onSelected: (_) => setState(() {
                            _sessionFilter = 'ALL';
                            _index = 0;
                            _selectedAnswer = null;
                            _restartStopwatch();
                          }),
                        ),
                        const SizedBox(width: 6),
                        ChoiceChip(
                          label: const Text('TTBT'),
                          selected: _sessionFilter == 'TTBT',
                          onSelected: (_) => setState(() {
                            _sessionFilter = 'TTBT';
                            if (_branchFilter != null &&
                                !_baseItems()
                                    .any((e) => e.branch == _branchFilter)) {
                              _branchFilter = null;
                            }
                            _index = 0;
                            _selectedAnswer = null;
                            _restartStopwatch();
                          }),
                        ),
                        const SizedBox(width: 6),
                        ChoiceChip(
                          label: const Text('KTBT'),
                          selected: _sessionFilter == 'KTBT',
                          onSelected: (_) => setState(() {
                            _sessionFilter = 'KTBT';
                            if (_branchFilter != null &&
                                !_baseItems()
                                    .any((e) => e.branch == _branchFilter)) {
                              _branchFilter = null;
                            }
                            _index = 0;
                            _selectedAnswer = null;
                            _restartStopwatch();
                          }),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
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
          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 6),
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text('Tüm Branşlar (${baseItems.length})',
                        style: const TextStyle(fontSize: 12)),
                    selected: _branchFilter == null,
                    visualDensity: VisualDensity.compact,
                    onSelected: (_) => setState(() {
                      _branchFilter = null;
                      _index = 0;
                      _selectedAnswer = null;
                      _restartStopwatch();
                    }),
                  ),
                ),
                ...branches.map((branch) {
                  final count =
                      baseItems.where((e) => e.branch == branch).length;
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
                        _selectedAnswer = null;
                        _restartStopwatch();
                      }),
                    ),
                  );
                }),
              ],
            ),
          ),
        ],
      );
    }

    if (items.isEmpty) {
      return Column(
        children: [
          buildFilterHeader(),
          Expanded(
            child: Center(
              child: FilledButton(
                onPressed: () => setState(() {
                  _sessionFilter = 'ALL';
                  _branchFilter = null;
                  _index = 0;
                  _selectedAnswer = null;
                  _restartStopwatch();
                }),
                child: const Text('Tüm İfadelere Dön'),
              ),
            ),
          ),
        ],
      );
    }

    final safeIdx = _index.clamp(0, items.length - 1);
    final item = items[safeIdx];
    final answered = _selectedAnswer != null;
    final isCorrect = answered && _selectedAnswer == item.isTrue;

    return Column(
      children: [
        buildFilterHeader(),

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
                      _restartStopwatch();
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
