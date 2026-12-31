import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../models/tus_models.dart';
import '../services/study_store.dart';
import '../theme/app_theme.dart';

enum McqFilter {
  all('Tümü'),
  unsolved('Çözülmemiş'),
  ttbt('TTBT (Temel)'),
  ktbt('KTBT (Klinik)'),
  wrongPool('Yanlış Havuzu');

  const McqFilter(this.label);
  final String label;
}

class McqScreen extends StatefulWidget {
  const McqScreen({
    super.key,
    required this.store,
    this.initialFilter = McqFilter.all,
    this.initialBranch,
    this.filterRequestId = 0,
  });

  final StudyStore store;
  final McqFilter initialFilter;
  final String? initialBranch;
  final int filterRequestId;

  @override
  State<McqScreen> createState() => _McqScreenState();
}

class _McqScreenState extends State<McqScreen> {
  late McqFilter _filter;
  String? _branchFilter;
  int _currentIndex = 0;
  final Set<int> _eliminatedOptions = {};
  int? _selectedOption;
  McqQuestion? _activeAnsweredQuestion;
  int _secondsElapsed = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _filter = widget.initialFilter;
    _branchFilter = widget.initialBranch;
    _startQuestionTimer();
  }

  @override
  void didUpdateWidget(covariant McqScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialFilter != widget.initialFilter ||
        oldWidget.initialBranch != widget.initialBranch ||
        oldWidget.filterRequestId != widget.filterRequestId) {
      setState(() {
        _filter = widget.initialFilter;
        _branchFilter = widget.initialBranch;
        _currentIndex = 0;
        _resetQuestionLocalState();
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startQuestionTimer() {
    _timer?.cancel();
    _secondsElapsed = 0;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      if (_selectedOption == null) {
        setState(() => _secondsElapsed++);
      }
    });
  }

  void _resetQuestionLocalState() {
    _eliminatedOptions.clear();
    _selectedOption = null;
    _activeAnsweredQuestion = null;
    _startQuestionTimer();
  }

  List<McqQuestion> _baseFilteredQuestions() {
    final all = widget.store.mcqs;
    return switch (_filter) {
      McqFilter.all => all,
      McqFilter.unsolved =>
        all.where((q) => !widget.store.mcqAttempts.containsKey(q.id)).toList(),
      McqFilter.ttbt => all.where((q) => q.session == 'TTBT').toList(),
      McqFilter.ktbt => all.where((q) => q.session == 'KTBT').toList(),
      McqFilter.wrongPool => widget.store.wrongPoolQuestions,
    };
  }

  List<String> _availableBranches(List<McqQuestion> base) {
    final map = <String, String>{};
    for (final q in base) {
      map.putIfAbsent(q.branch, () => q.session);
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

  List<McqQuestion> _filteredQuestions() {
    final base = _baseFilteredQuestions();
    if (_branchFilter == null) return base;
    return base.where((q) => q.branch == _branchFilter).toList();
  }

  Future<void> _selectOption(McqQuestion question, int index) async {
    if (_selectedOption != null) return;
    setState(() {
      _selectedOption = index;
      _activeAnsweredQuestion = question;
    });
    await widget.store.recordMcqAttempt(
      question: question,
      selectedIndex: index,
      eliminatedCount: _eliminatedOptions.length,
      secondsSpent: _secondsElapsed,
    );
  }

  void _toggleEliminate(int index) {
    if (_selectedOption != null) return;
    setState(() {
      if (_eliminatedOptions.contains(index)) {
        _eliminatedOptions.remove(index);
      } else {
        _eliminatedOptions.add(index);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final questions = _filteredQuestions();
    final cs = Theme.of(context).colorScheme;

    if (questions.isEmpty && _activeAnsweredQuestion == null) {
      final isBranchEmpty = _branchFilter != null;
      return Column(
        children: [
          _buildFilterBar(),
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.verified_rounded,
                        size: 56, color: AppColors.emerald),
                    const SizedBox(height: 12),
                    Text(
                      _filter == McqFilter.wrongPool
                          ? isBranchEmpty
                              ? '$_branchFilter yanlış havuzu tertemiz!'
                              : 'Yanlış havuzun tertemiz!'
                          : 'Bu filtrede soru bulunamadı',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          fontSize: 17, fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _filter == McqFilter.wrongPool
                          ? isBranchEmpty
                              ? 'Bu branşta yanlış yaptığın soru yok. İstersen tüm branş sorularını çözebilirsin.'
                              : 'Henüz yanlış yaptığın soru bulunmuyor. Tüm sorulardan çözmeye devam edebilirsin.'
                          : 'Başka bir branş veya oturum filtresi seçebilirsin.',
                      textAlign: TextAlign.center,
                      style:
                          TextStyle(color: cs.onSurface.withValues(alpha: 0.7)),
                    ),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      alignment: WrapAlignment.center,
                      children: [
                        if (isBranchEmpty && _filter == McqFilter.wrongPool)
                          FilledButton(
                            onPressed: () => setState(() {
                              _filter = McqFilter.all;
                              _currentIndex = 0;
                              _resetQuestionLocalState();
                            }),
                            child: Text('$_branchFilter Sorularını Çöz'),
                          ),
                        OutlinedButton(
                          onPressed: () => setState(() {
                            _filter = McqFilter.all;
                            _branchFilter = null;
                            _currentIndex = 0;
                            _resetQuestionLocalState();
                          }),
                          child: const Text('Tüm Sorulara Dön'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      );
    }

    final safeIndex =
        questions.isEmpty ? 0 : _currentIndex.clamp(0, questions.length - 1);
    final q = _activeAnsweredQuestion ?? questions[safeIndex];
    final previousAttempt = widget.store.mcqAttempts[q.id];
    final effectiveSelected = _selectedOption;
    final isAnswered = effectiveSelected != null;
    final overTime = _secondsElapsed > 81;

    return Column(
      children: [
        _buildFilterBar(),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
            children: [
              // Metadata & 81s Tempo Bar
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        _BadgeChip(
                          label: '${q.session} • ${q.branch}',
                          color: q.session == 'TTBT'
                              ? AppColors.indigo
                              : AppColors.teal,
                        ),
                        _BadgeChip(
                          label: q.difficultyLabel,
                          color: q.difficulty == 3
                              ? AppColors.coral
                              : q.difficulty == 2
                                  ? AppColors.amber
                                  : AppColors.emerald,
                        ),
                        if (q.isVignette)
                          const _BadgeChip(label: 'Vaka', color: AppColors.sky),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: (overTime ? AppColors.coral : cs.primary)
                          .withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.timer_outlined,
                          size: 14,
                          color: overTime ? AppColors.coral : cs.primary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${_secondsElapsed}s / 81s',
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: overTime ? AppColors.coral : cs.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Negative stem warning banner
              if (q.hasNegativeStem)
                Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColors.amber.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                        color: AppColors.amber.withValues(alpha: 0.45)),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.warning_amber_rounded,
                          size: 18, color: AppColors.amber),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'DİKKAT: Olumsuz soru kökü (YANLIŞTIR / YER ALMAZ) — 5 şıkkı tek tek doğrula!',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: AppColors.amber,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

              // Question Stem Card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              q.subtopic,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: cs.primary,
                              ),
                            ),
                          ),
                          Text(
                            q.frequencyTag,
                            style: TextStyle(
                              fontSize: 11,
                              color: cs.onSurface.withValues(alpha: 0.6),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        q.stem,
                        style: const TextStyle(
                          fontSize: 15,
                          height: 1.5,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),

              if (!isAnswered)
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                  child: Row(
                    children: [
                      Icon(Icons.strikethrough_s_rounded,
                          size: 15, color: cs.onSurface.withValues(alpha: 0.6)),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          'İpucu: Çeldirici elemek için sağdaki (✕) simgesine dokun (Eleme Kalibrasyonu ölçülür).',
                          style: TextStyle(
                            fontSize: 11.5,
                            color: cs.onSurface.withValues(alpha: 0.6),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

              // 5 Options (A-E)
              ...List.generate(q.options.length, (i) {
                const letters = ['A', 'B', 'C', 'D', 'E'];
                final isEliminated = _eliminatedOptions.contains(i);
                final isCorrectOption = i == q.correctIndex;
                final isSelected = effectiveSelected == i;

                Color? borderColor;
                Color? fillColor;
                if (isAnswered) {
                  if (isCorrectOption) {
                    borderColor = AppColors.emerald;
                    fillColor = AppColors.emerald.withValues(alpha: 0.14);
                  } else if (isSelected) {
                    borderColor = AppColors.coral;
                    fillColor = AppColors.coral.withValues(alpha: 0.14);
                  }
                } else if (isEliminated) {
                  borderColor = cs.onSurface.withValues(alpha: 0.15);
                }

                return Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Material(
                    color: fillColor ?? Theme.of(context).cardTheme.color,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                      side: BorderSide(
                        color: borderColor ??
                            cs.outline.withValues(alpha: 0.28),
                        width: (isAnswered && (isCorrectOption || isSelected))
                            ? 1.8
                            : 1,
                      ),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: isAnswered ? null : () => _selectOption(q, i),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 12),
                        child: Row(
                          children: [
                            Container(
                              width: 30,
                              height: 30,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: isAnswered && isCorrectOption
                                    ? AppColors.emerald
                                    : isAnswered && isSelected
                                        ? AppColors.coral
                                        : cs.primary.withValues(alpha: 0.14),
                              ),
                              child: Text(
                                letters[i],
                                style: TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 13,
                                  color: isAnswered &&
                                          (isCorrectOption || isSelected)
                                      ? Colors.white
                                      : cs.primary,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                q.options[i],
                                style: TextStyle(
                                  fontSize: 14,
                                  height: 1.35,
                                  decoration: isEliminated && !isAnswered
                                      ? TextDecoration.lineThrough
                                      : null,
                                  color: isEliminated && !isAnswered
                                      ? cs.onSurface.withValues(alpha: 0.38)
                                      : cs.onSurface,
                                ),
                              ),
                            ),
                            if (!isAnswered)
                              IconButton(
                                tooltip: 'Şıkkı Ele (Üstünü Çiz)',
                                visualDensity: VisualDensity.compact,
                                onPressed: () => _toggleEliminate(i),
                                icon: Icon(
                                  isEliminated
                                      ? Icons.undo_rounded
                                      : Icons.close_rounded,
                                  size: 18,
                                  color: isEliminated
                                      ? AppColors.amber
                                      : cs.onSurface.withValues(alpha: 0.4),
                                ),
                              )
                            else if (isCorrectOption)
                              const Icon(Icons.check_circle_rounded,
                                  color: AppColors.emerald, size: 22)
                            else if (isSelected)
                              const Icon(Icons.cancel_rounded,
                                  color: AppColors.coral, size: 22),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }),

              // Rich UWorld-style 5-Option Analysis & 4D Error Autopsy
              if (isAnswered) ...[
                const SizedBox(height: 16),
                _buildErrorAutopsySection(q, previousAttempt),
                const SizedBox(height: 12),
                _buildFiveOptionAnalysisCard(q),
              ],
            ],
          ),
        ),

        // Bottom Question Navigator
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: Theme.of(context).cardTheme.color,
            border: Border(
              top: BorderSide(color: cs.outline.withValues(alpha: 0.2)),
            ),
          ),
          child: Row(
            children: [
              OutlinedButton.icon(
                onPressed: safeIndex > 0
                    ? () => setState(() {
                          _currentIndex = safeIndex - 1;
                          _resetQuestionLocalState();
                        })
                    : null,
                icon: const Icon(Icons.arrow_back_rounded, size: 18),
                label: const Text('Önceki'),
              ),
              const Spacer(),
              Text(
                questions.isEmpty
                    ? 'Tamamlandı'
                    : 'Soru ${safeIndex + 1} / ${questions.length}',
                style:
                    const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
              ),
              const Spacer(),
              FilledButton.icon(
                onPressed: (_activeAnsweredQuestion != null &&
                            !questions
                                .any((item) => item.id == _activeAnsweredQuestion!.id)) ||
                        safeIndex < questions.length - 1
                    ? () => setState(() {
                          if (_activeAnsweredQuestion != null &&
                              !questions.any((item) =>
                                  item.id == _activeAnsweredQuestion!.id)) {
                            _currentIndex = questions.isEmpty
                                ? 0
                                : safeIndex.clamp(0, questions.length - 1);
                          } else {
                            _currentIndex = safeIndex + 1;
                          }
                          _resetQuestionLocalState();
                        })
                    : null,
                icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                label: const Text('Sonraki'),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFilterBar() {
    final baseQuestions = _baseFilteredQuestions();
    final branches = _availableBranches(baseQuestions);
    return Column(
      children: [
        SizedBox(
          height: 46,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            children: McqFilter.values.map((f) {
              final selected = _filter == f;
              final count = switch (f) {
                McqFilter.all => widget.store.mcqs.length,
                McqFilter.unsolved => widget.store.mcqs
                    .where((q) => !widget.store.mcqAttempts.containsKey(q.id))
                    .length,
                McqFilter.ttbt =>
                  widget.store.mcqs.where((q) => q.session == 'TTBT').length,
                McqFilter.ktbt =>
                  widget.store.mcqs.where((q) => q.session == 'KTBT').length,
                McqFilter.wrongPool => widget.store.wrongPoolQuestions.length,
              };
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text('${f.label} ($count)'),
                  selected: selected,
                  onSelected: (_) => setState(() {
                    _filter = f;
                    final nextBase = _baseFilteredQuestions();
                    if (_branchFilter != null &&
                        !nextBase.any((q) => q.branch == _branchFilter)) {
                      _branchFilter = null;
                    }
                    _currentIndex = 0;
                    _resetQuestionLocalState();
                  }),
                ),
              );
            }).toList(),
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
                  label: Text('Tüm Branşlar (${baseQuestions.length})',
                      style: const TextStyle(fontSize: 12)),
                  selected: _branchFilter == null,
                  visualDensity: VisualDensity.compact,
                  onSelected: (_) => setState(() {
                    _branchFilter = null;
                    _currentIndex = 0;
                    _resetQuestionLocalState();
                  }),
                ),
              ),
              ...branches.map((branch) {
                final count =
                    baseQuestions.where((q) => q.branch == branch).length;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text('$branch ($count)',
                        style: const TextStyle(fontSize: 12)),
                    selected: _branchFilter == branch,
                    visualDensity: VisualDensity.compact,
                    onSelected: (_) => setState(() {
                      _branchFilter = _branchFilter == branch ? null : branch;
                      _currentIndex = 0;
                      _resetQuestionLocalState();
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

  Widget _buildErrorAutopsySection(McqQuestion q, McqAttempt? attempt) {
    final isWrong = _selectedOption != q.correctIndex;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  isWrong
                      ? Icons.biotech_rounded
                      : Icons.check_circle_rounded,
                  color: isWrong ? AppColors.coral : AppColors.emerald,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    isWrong
                        ? '4 Boyutlu Hata Otopsisi — Bu soruyu neden kaçırdın?'
                        : 'Harika! Şüpheli hissettiysen yine de etiketleyebilirsin:',
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: ErrorAutopsyType.values.map((t) {
                final selected = attempt?.autopsyType == t;
                return ChoiceChip(
                  label: Text(t.label, style: const TextStyle(fontSize: 12)),
                  selected: selected,
                  onSelected: (_) => widget.store.setMcqAutopsy(q.id, t),
                );
              }).toList(),
            ),
            if (attempt?.autopsyType != null) ...[
              const SizedBox(height: 8),
              Text(
                'Öneri: ${attempt!.autopsyType!.advice}',
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.teal,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildFiveOptionAnalysisCard(McqQuestion q) {
    const letters = ['A', 'B', 'C', 'D', 'E'];
    final cs = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.menu_book_rounded, color: AppColors.teal, size: 19),
                SizedBox(width: 8),
                Text(
                  '5 Şık Çözümlemesi (Çeldirici Analizi)',
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14.5),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...List.generate(q.optionExplanations.length, (i) {
              final isCorrect = i == q.correctIndex;
              return Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: (isCorrect ? AppColors.emerald : cs.onSurface)
                      .withValues(alpha: isCorrect ? 0.12 : 0.04),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: (isCorrect ? AppColors.emerald : cs.outline)
                        .withValues(alpha: isCorrect ? 0.45 : 0.18),
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${letters[i]}) ',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        color: isCorrect ? AppColors.emerald : cs.onSurface,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        q.optionExplanations[i],
                        style: const TextStyle(fontSize: 13, height: 1.4),
                      ),
                    ),
                  ],
                ),
              );
            }),
            const SizedBox(height: 6),

            // Trap Note
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.amber.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.lightbulb_outline_rounded,
                      color: AppColors.amber, size: 18),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'TUS Tuzak Notu: ${q.trapNote}',
                      style: const TextStyle(
                        fontSize: 12.5,
                        height: 1.4,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),

            // Basic-Clinical Bridge
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.indigo.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.hub_outlined,
                      color: AppColors.indigo, size: 18),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Temel ↔ Klinik Köprüsü: ${q.bridgeNote}',
                      style: const TextStyle(fontSize: 12.5, height: 1.4),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),

            // Reference
            Row(
              children: [
                Icon(Icons.verified_outlined,
                    size: 15, color: cs.onSurface.withValues(alpha: 0.6)),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'Kaynak: ${q.reference}',
                    style: TextStyle(
                      fontSize: 11.5,
                      fontStyle: FontStyle.italic,
                      color: cs.onSurface.withValues(alpha: 0.65),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _BadgeChip extends StatelessWidget {
  const _BadgeChip({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
