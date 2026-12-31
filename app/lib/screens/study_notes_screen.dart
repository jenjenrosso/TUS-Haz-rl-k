import 'package:material_ui/material_ui.dart';

import '../models/tus_models.dart';
import '../services/study_store.dart';
import '../theme/app_theme.dart';

class StudyNotesScreen extends StatefulWidget {
  const StudyNotesScreen({
    super.key,
    required this.store,
    required this.onSolveBranchMcqs,
    required this.onStudyBranchCards,
    this.initialBranch,
  });

  final StudyStore store;
  final String? initialBranch;
  final void Function(String branch) onSolveBranchMcqs;
  final void Function(String branch) onStudyBranchCards;

  @override
  State<StudyNotesScreen> createState() => _StudyNotesScreenState();
}

class _StudyNotesScreenState extends State<StudyNotesScreen> {
  String _sessionFilter = 'ALL'; // ALL, TTBT, KTBT
  String? _branchFilter;

  @override
  void initState() {
    super.initState();
    _branchFilter = widget.initialBranch;
  }

  List<String> _availableBranches() {
    final source = _sessionFilter == 'ALL'
        ? widget.store.studyNotes
        : widget.store.studyNotes
            .where((n) => n.session == _sessionFilter)
            .toList();
    final map = <String, String>{};
    for (final n in source) {
      map.putIfAbsent(n.branch, () => n.session);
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

  List<StudyNote> _filteredNotes() {
    return widget.store.studyNotes.where((n) {
      if (_sessionFilter != 'ALL' && n.session != _sessionFilter) return false;
      if (_branchFilter != null && n.branch != _branchFilter) return false;
      return true;
    }).toList();
  }

  void _openNote(StudyNote note) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => StudyNoteDetailScreen(
          store: widget.store,
          note: note,
          onSolveBranchMcqs: (branch) {
            Navigator.of(context).popUntil((route) => route.isFirst);
            widget.onSolveBranchMcqs(branch);
          },
          onStudyBranchCards: (branch) {
            Navigator.of(context).popUntil((route) => route.isFirst);
            widget.onStudyBranchCards(branch);
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.store,
      builder: (context, _) {
        final cs = Theme.of(context).colorScheme;
        final branches = _availableBranches();
        final notes = _filteredNotes();
        final readCount = widget.store.readNotesCount;
        final totalCount = widget.store.studyNotes.length;
        final readRatio = totalCount == 0 ? 0.0 : readCount / totalCount;

        return Scaffold(
          appBar: AppBar(
            title: const Text(
              'Hap Föyler • Kısa Özet Notlar',
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 17),
            ),
          ),
          body: Column(
            children: [
              // Brand header card
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 6, 16, 8),
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.brandNavy,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: AppColors.brandGold.withValues(alpha: 0.35),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 9, vertical: 3),
                            decoration: BoxDecoration(
                              color: AppColors.brandGold.withValues(alpha: 0.18),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Text(
                              '1–2 DK HIZLI TEKRAR',
                              style: TextStyle(
                                color: AppColors.brandGold,
                                fontSize: 10.5,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.4,
                              ),
                            ),
                          ),
                          const Spacer(),
                          Text(
                            '$readCount / $totalCount okundu',
                            style: TextStyle(
                              color: AppColors.brandIvory.withValues(alpha: 0.85),
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${widget.store.noteBranches.length} TUS branşı için yüksek getirili çekirdek mekanizma, sık karıştırılanlar karşılaştırması ve sınav tuzakları.',
                        style: const TextStyle(
                          color: AppColors.brandIvory,
                          fontSize: 12.5,
                          height: 1.38,
                        ),
                      ),
                      const SizedBox(height: 10),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: LinearProgressIndicator(
                          value: readRatio,
                          minHeight: 6,
                          backgroundColor: Colors.white.withValues(alpha: 0.16),
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            AppColors.brandGold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Session filter chips
              SizedBox(
                height: 44,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    for (final entry in const [
                      ('ALL', 'Tümü'),
                      ('TTBT', 'TTBT (Temel)'),
                      ('KTBT', 'KTBT (Klinik)'),
                    ])
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(entry.$2),
                          selected: _sessionFilter == entry.$1,
                          onSelected: (_) => setState(() {
                            _sessionFilter = entry.$1;
                            if (_branchFilter != null &&
                                !_availableBranches().contains(_branchFilter)) {
                              _branchFilter = null;
                            }
                          }),
                        ),
                      ),
                  ],
                ),
              ),

              // Branch filter chips
              SizedBox(
                height: 46,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: const Text('Tüm Branşlar'),
                        selected: _branchFilter == null,
                        onSelected: (_) => setState(() => _branchFilter = null),
                      ),
                    ),
                    ...branches.map((branch) {
                      final count = widget.store.studyNotes
                          .where((n) =>
                              n.branch == branch &&
                              (_sessionFilter == 'ALL' ||
                                  n.session == _sessionFilter))
                          .length;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text('$branch ($count)'),
                          selected: _branchFilter == branch,
                          onSelected: (_) => setState(() {
                            _branchFilter =
                                _branchFilter == branch ? null : branch;
                          }),
                        ),
                      );
                    }),
                  ],
                ),
              ),

              // Notes list
              Expanded(
                child: notes.isEmpty
                    ? Center(
                        child: Text(
                          'Bu filtreye uygun özet föy bulunamadı.',
                          style: TextStyle(
                            color: cs.onSurface.withValues(alpha: 0.7),
                          ),
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                        itemCount: notes.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 10),
                        itemBuilder: (context, index) {
                          final note = notes[index];
                          final isRead = widget.store.isNoteRead(note.id);
                          return _StudyNoteListCard(
                            note: note,
                            isRead: isRead,
                            onTap: () => _openNote(note),
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _StudyNoteListCard extends StatelessWidget {
  const _StudyNoteListCard({
    required this.note,
    required this.isRead,
    required this.onTap,
  });

  final StudyNote note;
  final bool isRead;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final sessionColor =
        note.session == 'TTBT' ? AppColors.indigo : AppColors.teal;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: sessionColor.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '${note.session} • ${note.branch}',
                      style: TextStyle(
                        color: sessionColor,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppColors.brandGold.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '${note.readingMinutes} dk',
                      style: TextStyle(
                        color: Theme.of(context).brightness == Brightness.dark
                            ? AppColors.brandGold
                            : AppColors.brandNavy,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const Spacer(),
                  if (isRead)
                    const Icon(
                      Icons.check_circle_rounded,
                      size: 18,
                      color: AppColors.emerald,
                    )
                  else
                    Icon(
                      Icons.chevron_right_rounded,
                      size: 20,
                      color: cs.onSurface.withValues(alpha: 0.45),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                note.title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  height: 1.28,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                note.subtopic,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: cs.primary,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                note.summaryLead,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12.5,
                  height: 1.38,
                  color: cs.onSurface.withValues(alpha: 0.72),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class StudyNoteDetailScreen extends StatefulWidget {
  const StudyNoteDetailScreen({
    super.key,
    required this.store,
    required this.note,
    required this.onSolveBranchMcqs,
    required this.onStudyBranchCards,
  });

  final StudyStore store;
  final StudyNote note;
  final void Function(String branch) onSolveBranchMcqs;
  final void Function(String branch) onStudyBranchCards;

  @override
  State<StudyNoteDetailScreen> createState() => _StudyNoteDetailScreenState();
}

class _StudyNoteDetailScreenState extends State<StudyNoteDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        widget.store.markNoteRead(widget.note.id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final note = widget.note;
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final branchMcqCount =
        widget.store.mcqs.where((q) => q.branch == note.branch).length;
    final branchCardCount =
        widget.store.flashcards.where((c) => c.branch == note.branch).length;

    return AnimatedBuilder(
      animation: widget.store,
      builder: (context, _) {
        final isRead = widget.store.isNoteRead(note.id);
        return Scaffold(
          appBar: AppBar(
            title: Text(
              '${note.branch} • Hap Föy',
              style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16.5),
            ),
            actions: [
              IconButton(
                tooltip: isRead ? 'Okunmadı İşaretle' : 'Okundu İşaretle',
                onPressed: () => widget.store.toggleNoteRead(note.id),
                icon: Icon(
                  isRead
                      ? Icons.check_circle_rounded
                      : Icons.check_circle_outline_rounded,
                  color: isRead ? AppColors.emerald : null,
                ),
              ),
            ],
          ),
          body: Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                  children: [
                    // Hero Note Header (Brand Navy / Ivory / Gold)
                    Container(
                      padding: const EdgeInsets.all(16),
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
                          Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            children: [
                              _HeaderTag(
                                text: '${note.session} • ${note.branch}',
                                color: AppColors.brandGold,
                              ),
                              _HeaderTag(
                                text: '${note.readingMinutes} dk okuma',
                                color: AppColors.brandIvory,
                              ),
                              _HeaderTag(
                                text: note.frequencyTag,
                                color: const Color(0xFF5EEAD4),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            note.title,
                            style: const TextStyle(
                              color: AppColors.brandIvory,
                              fontSize: 19,
                              fontWeight: FontWeight.w800,
                              height: 1.25,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            note.subtopic,
                            style: const TextStyle(
                              color: AppColors.brandGold,
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            note.summaryLead,
                            style: TextStyle(
                              color: AppColors.brandIvory.withValues(alpha: 0.9),
                              fontSize: 13.5,
                              height: 1.45,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Core Mechanisms & Criteria
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Row(
                              children: [
                                Icon(Icons.fact_check_rounded,
                                    color: AppColors.teal, size: 19),
                                SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    'Çekirdek Mekanizma & Tanı Kriterleri',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w800,
                                      fontSize: 14.5,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            ...List.generate(note.keyPoints.length, (i) {
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: 22,
                                      height: 22,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        color: isDark
                                            ? AppColors.brandGold
                                                .withValues(alpha: 0.2)
                                            : AppColors.brandNavy
                                                .withValues(alpha: 0.12),
                                        shape: BoxShape.circle,
                                      ),
                                      child: Text(
                                        '${i + 1}',
                                        style: TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w800,
                                          color: isDark
                                              ? AppColors.brandGold
                                              : AppColors.brandNavy,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Text(
                                        note.keyPoints[i],
                                        style: const TextStyle(
                                          fontSize: 13.5,
                                          height: 1.45,
                                        ),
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
                    const SizedBox(height: 12),

                    // Commonly Confused Comparisons
                    if (note.confusions.isNotEmpty) ...[
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Row(
                                children: [
                                  Icon(Icons.compare_arrows_rounded,
                                      color: AppColors.sky, size: 20),
                                  SizedBox(width: 8),
                                  Text(
                                    'Sık Karıştırılanlar Karşılaştırması',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w800,
                                      fontSize: 14.5,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              ...note.confusions.map((c) {
                                return Container(
                                  margin: const EdgeInsets.only(bottom: 10),
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: cs.onSurface.withValues(alpha: 0.04),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: cs.outline.withValues(alpha: 0.2),
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        c.title,
                                        style: TextStyle(
                                          fontSize: 12.5,
                                          fontWeight: FontWeight.w800,
                                          color: cs.primary,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            child: Container(
                                              padding: const EdgeInsets.all(8),
                                              decoration: BoxDecoration(
                                                color: AppColors.teal
                                                    .withValues(alpha: 0.1),
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              child: Text(
                                                c.left,
                                                style: const TextStyle(
                                                  fontSize: 12,
                                                  height: 1.35,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          Expanded(
                                            child: Container(
                                              padding: const EdgeInsets.all(8),
                                              decoration: BoxDecoration(
                                                color: AppColors.indigo
                                                    .withValues(alpha: 0.1),
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              child: Text(
                                                c.right,
                                                style: const TextStyle(
                                                  fontSize: 12,
                                                  height: 1.35,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                );
                              }),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],

                    // TUS Trap Callout
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.amber.withValues(alpha: 0.13),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: AppColors.amber.withValues(alpha: 0.4),
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.warning_amber_rounded,
                              color: AppColors.amber, size: 20),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'TUS Tuzağı: ${note.trapNote}',
                              style: const TextStyle(
                                fontSize: 13,
                                height: 1.42,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    if (note.bridgeNote.isNotEmpty) ...[
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.indigo.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(Icons.hub_outlined,
                                color: AppColors.indigo, size: 19),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                'Temel ↔ Klinik Köprüsü: ${note.bridgeNote}',
                                style: const TextStyle(
                                  fontSize: 12.8,
                                  height: 1.42,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: 12),

                    // Textbook Reference
                    Row(
                      children: [
                        Icon(
                          Icons.verified_outlined,
                          size: 15,
                          color: cs.onSurface.withValues(alpha: 0.6),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            'Kaynak: ${note.reference}',
                            style: TextStyle(
                              fontSize: 11.5,
                              fontStyle: FontStyle.italic,
                              color: cs.onSurface.withValues(alpha: 0.68),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Not: Yalnızca TUS hazırlığı amaçlı eğitim materyalidir; tıbbi tavsiye değildir.',
                      style: TextStyle(
                        fontSize: 10.5,
                        color: cs.onSurface.withValues(alpha: 0.5),
                      ),
                    ),
                  ],
                ),
              ),

              // Bottom CTA Bar: Jump to Branch MCQs or Branch Flashcards
              Container(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardTheme.color,
                  border: Border(
                    top: BorderSide(color: cs.outline.withValues(alpha: 0.2)),
                  ),
                ),
                child: SafeArea(
                  top: false,
                  child: Row(
                    children: [
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: branchMcqCount > 0
                              ? () => widget.onSolveBranchMcqs(note.branch)
                              : null,
                          style: FilledButton.styleFrom(
                            backgroundColor: AppColors.brandNavy,
                            foregroundColor: AppColors.brandIvory,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 11),
                          ),
                          icon: const Icon(Icons.quiz_rounded, size: 17),
                          label: Text(
                            branchMcqCount > 0
                                ? 'Bu Branşın Sorularını Çöz ($branchMcqCount)'
                                : 'Soru Yok (Yakında)',
                            maxLines: 2,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              height: 1.15,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: branchCardCount > 0
                              ? () => widget.onStudyBranchCards(note.branch)
                              : null,
                          style: OutlinedButton.styleFrom(
                            foregroundColor: isDark
                                ? AppColors.brandGold
                                : AppColors.brandNavy,
                            side: BorderSide(
                              color: isDark
                                  ? AppColors.brandGold.withValues(alpha: 0.6)
                                  : AppColors.brandNavy.withValues(alpha: 0.45),
                            ),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 11),
                          ),
                          icon: const Icon(Icons.layers_rounded, size: 17),
                          label: Text(
                            branchCardCount > 0
                                ? 'Bu Branşın Kartlarını Çalış ($branchCardCount)'
                                : 'Kart Yok (Yakında)',
                            maxLines: 2,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              height: 1.15,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _HeaderTag extends StatelessWidget {
  const _HeaderTag({required this.text, required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withValues(alpha: 0.35)),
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
