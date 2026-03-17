import 'package:eng_dictionary_ai/core/widgets/wondrous_panel.dart';
import 'package:eng_dictionary_ai/core/widgets/wondrous_pattern_background.dart';
import 'package:eng_dictionary_ai/presentation/pages/dev_page.dart';
import 'package:eng_dictionary_ai/presentation/pages/home_page.dart';
import 'package:eng_dictionary_ai/presentation/pages/review_page.dart';
import 'package:eng_dictionary_ai/presentation/pages/words_database_page.dart';
import 'package:flutter/cupertino.dart';

class RootPage extends StatefulWidget {
  const RootPage({super.key});

  @override
  State<RootPage> createState() => _RootPageState();
}

class _RootPageState extends State<RootPage> {
  int _tab = 0;

  // No initialization required

  @override
  Widget build(BuildContext context) {
    final pages = [
      const HomePage(),
      const ReviewPage(),
      const WordsDatabasePage(),
      const DevPage(),
    ];

    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFF0C0F14),
      child: Stack(
        children: [
          const IgnorePointer(
            child: WondrousPatternBackground(),
          ),
          Positioned.fill(
            child: IndexedStack(
              index: _tab,
              children: pages,
            ),
          ),
          SafeArea(
            bottom: false,
            child: Align(
              alignment: Alignment.bottomCenter,
              child: _BottomBar(
                selectedIndex: _tab,
                onTabSelected: (i) => setState(() => _tab = i),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar({
    required this.selectedIndex,
    required this.onTabSelected,
  });

  final int selectedIndex;
  final ValueChanged<int> onTabSelected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: WondrousPanel(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        radius: 24,
        backgroundColor: const Color(0xFF111821),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _TabButton(
              icon: CupertinoIcons.home,
              label: 'Main',
              selected: selectedIndex == 0,
              onTap: () => onTabSelected(0),
            ),
            _TabButton(
              icon: CupertinoIcons.clock,
              label: 'Review',
              selected: selectedIndex == 1,
              onTap: () => onTabSelected(1),
            ),
            _TabButton(
              icon: CupertinoIcons.book,
              label: 'Words',
              selected: selectedIndex == 2,
              onTap: () => onTabSelected(2),
            ),
            _TabButton(
              icon: CupertinoIcons.settings,
              label: 'Dev',
              selected: selectedIndex == 3,
              onTap: () => onTabSelected(3),
            ),
          ],
        ),
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  const _TabButton({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected
        ? CupertinoColors.activeBlue
        : CupertinoTheme.of(context).textTheme.textStyle.color;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color),
            const SizedBox(height: 4),
            Text(label, style: TextStyle(color: color)),
          ],
        ),
      ),
    );
  }
}
