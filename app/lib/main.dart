import 'package:material_ui/material_ui.dart';

import 'screens/analytics_screen.dart';
import 'screens/flashcard_screen.dart';
import 'screens/home_screen.dart';
import 'screens/mcq_screen.dart';
import 'screens/study_notes_screen.dart';
import 'screens/true_false_screen.dart';
import 'services/study_store.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const TusProApp());
}

class TusProApp extends StatefulWidget {
  const TusProApp({super.key, this.store});

  final StudyStore? store;

  @override
  State<TusProApp> createState() => _TusProAppState();
}

class _TusProAppState extends State<TusProApp> {
  late final StudyStore _store;
  late final bool _ownsStore;

  @override
  void initState() {
    super.initState();
    _ownsStore = widget.store == null;
    _store = widget.store ?? StudyStore();
    _store.initialize();
  }

  @override
  void dispose() {
    if (_ownsStore) {
      _store.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _store,
      builder: (context, _) {
        return MaterialApp(
          title: 'TUS Pro 2027',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: _store.isDarkMode ? ThemeMode.dark : ThemeMode.light,
          home: MainShell(store: _store),
        );
      },
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key, required this.store});

  final StudyStore store;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _tabIndex = 0;
  McqFilter _mcqInitialFilter = McqFilter.all;
  String? _mcqInitialBranch;
  String? _cardInitialBranch;
  String? _tfInitialBranch;
  int _mcqFilterRequestId = 0;
  int _cardFilterRequestId = 0;
  int _tfFilterRequestId = 0;

  String _titleForTab(int index) {
    return switch (index) {
      0 => 'TUS Pro 2027 • Nöbet Kokpiti',
      1 => 'Çoktan Seçmeli (${widget.store.mcqs.length} Soru)',
      2 => 'FSRS Akıllı Kartlar (${widget.store.flashcards.length})',
      3 => 'Doğru / Yanlış Sprinti (${widget.store.trueFalses.length})',
      _ => 'Performans & Puan Pusulası',
    };
  }

  void _navigateToTab(
    int index, {
    bool wrongPoolOnly = false,
    String? branch,
  }) {
    setState(() {
      if (index == 1) {
        _mcqInitialFilter =
            wrongPoolOnly ? McqFilter.wrongPool : McqFilter.all;
        _mcqInitialBranch = branch;
        _mcqFilterRequestId++;
      } else if (index == 2) {
        _cardInitialBranch = branch;
        _cardFilterRequestId++;
      } else if (index == 3) {
        _tfInitialBranch = branch;
        _tfFilterRequestId++;
      }
      _tabIndex = index;
    });
  }

  void _openStudyNotes({String? branch, String? subtopic}) {
    if (branch != null && subtopic != null) {
      final matched = widget.store.findNoteFor(
        branch: branch,
        subtopic: subtopic,
      );
      if (matched != null) {
        Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => StudyNoteDetailScreen(
              store: widget.store,
              note: matched,
              onSolveBranchMcqs: (b) {
                Navigator.of(context).popUntil((route) => route.isFirst);
                _navigateToTab(1, branch: b);
              },
              onStudyBranchCards: (b) {
                Navigator.of(context).popUntil((route) => route.isFirst);
                _navigateToTab(2, branch: b);
              },
            ),
          ),
        );
        return;
      }
    }

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => StudyNotesScreen(
          store: widget.store,
          initialBranch: branch,
          onSolveBranchMcqs: (b) => _navigateToTab(1, branch: b),
          onStudyBranchCards: (b) => _navigateToTab(2, branch: b),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.store.isLoaded) {
      return const Scaffold(
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 14),
              Text('TUS Pro 2027 yükleniyor...'),
            ],
          ),
        ),
      );
    }

    final screens = [
      HomeScreen(
        store: widget.store,
        onNavigateTab: _navigateToTab,
        onOpenNotes: ({String? branch}) => _openStudyNotes(branch: branch),
      ),
      McqScreen(
        store: widget.store,
        initialFilter: _mcqInitialFilter,
        initialBranch: _mcqInitialBranch,
        filterRequestId: _mcqFilterRequestId,
      ),
      FlashcardScreen(
        store: widget.store,
        initialBranch: _cardInitialBranch,
        filterRequestId: _cardFilterRequestId,
      ),
      TrueFalseScreen(
        store: widget.store,
        initialBranch: _tfInitialBranch,
        filterRequestId: _tfFilterRequestId,
      ),
      AnalyticsScreen(
        store: widget.store,
        onOpenNotes: _openStudyNotes,
        onSolveBranchMcqs: ({
          required String branch,
          required bool wrongPoolOnly,
        }) =>
            _navigateToTab(1, wrongPoolOnly: wrongPoolOnly, branch: branch),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _titleForTab(_tabIndex),
          style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 17),
        ),
        actions: [
          IconButton(
            tooltip: 'Hap Föyler (Özet Notlar)',
            onPressed: () => _openStudyNotes(),
            icon: const Icon(Icons.menu_book_rounded),
          ),
          IconButton(
            tooltip: widget.store.isDarkMode
                ? 'Aydınlık Moda Geç'
                : 'Karanlık (Nöbet) Moda Geç',
            onPressed: widget.store.toggleDarkMode,
            icon: Icon(
              widget.store.isDarkMode
                  ? Icons.light_mode_rounded
                  : Icons.dark_mode_rounded,
            ),
          ),
        ],
      ),
      body: screens[_tabIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tabIndex,
        onDestinationSelected: (i) => _navigateToTab(i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard_rounded),
            label: 'Kokpit',
          ),
          NavigationDestination(
            icon: Icon(Icons.quiz_outlined),
            selectedIcon: Icon(Icons.quiz_rounded),
            label: 'Sorular',
          ),
          NavigationDestination(
            icon: Icon(Icons.layers_outlined),
            selectedIcon: Icon(Icons.layers_rounded),
            label: 'Kartlar',
          ),
          NavigationDestination(
            icon: Icon(Icons.bolt_outlined),
            selectedIcon: Icon(Icons.bolt_rounded),
            label: 'D / Y',
          ),
          NavigationDestination(
            icon: Icon(Icons.insights_outlined),
            selectedIcon: Icon(Icons.insights_rounded),
            label: 'Pusula',
          ),
        ],
      ),
    );
  }
}
