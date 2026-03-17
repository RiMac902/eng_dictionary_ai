import 'package:eng_dictionary_ai/core/widgets/wondrous_panel.dart';
import 'package:eng_dictionary_ai/presentation/widgets/notion_api_key_card.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:eng_dictionary_ai/core/widgets/snake_layout.dart';
import 'package:eng_dictionary_ai/presentation/pages/hero_grid_page.dart';
import 'package:eng_dictionary_ai/core/animations/reveal_animation.dart';
import 'package:eng_dictionary_ai/presentation/list_of_pages/animation_lab.dart';

class DevPage extends StatelessWidget {
  const DevPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.transparent,
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: WondrousPanel(
                padding: EdgeInsets.zero,
                radius: 24,
                backgroundColor: const Color(0xFF111821),
                child: Container(
                  height: 52,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  alignment: Alignment.center,
                  child: const Text(
                    'Developer',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(left: 16, right: 16, top: 16, bottom: kBottomNavigationBarHeight * 2),
                child: Column(
                  children: [
                    const NotionApiKeyCard(),
                    const SizedBox(height: 16),
                    // Snake Layout
                    Center(
                      child: SnakeRenderWidget(
                    vertical: true,
                    height: 220,
                    count: 18,
                    spacing: 120,
                    amplitude: 60,
                    wavelength: 320,
                    leftPadding: 40,
                    lineColor: const Color(0x99FFFFFF),
                    strokeWidth: 2.0,
                    children: List.generate(18, (i) {
                      if (i == 0) {
                        // Button for Hero Grid Gallery at position 1
                        return GestureDetector(
                          onTap: () => Navigator.push(
                            context,
                            CupertinoPageRoute(
                              builder: (context) => const HeroGridPage(),
                            ),
                          ),
                          child: Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: const Color(0x6600FF00),
                              border: Border.all(
                                color: const Color(0x99FFFFFF),
                                width: 2,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: const Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  CupertinoIcons.photo,
                                  color: Colors.white,
                                  size: 28,
                                ),
                                SizedBox(height: 4),
                                Text(
                                  '#1',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }
                      if (i == 1) {
                        // Button for Reveal Animation at position 2
                        return GestureDetector(
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => RevealPage(),
                            ),
                          ),
                          child: Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: const Color(0x66FF6B00),
                              border: Border.all(
                                color: const Color(0x99FFFFFF),
                                width: 2,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: const Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  CupertinoIcons.circle_grid_3x3,
                                  color: Colors.white,
                                  size: 28,
                                ),
                                SizedBox(height: 4),
                                Text(
                                  '#2',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }
                      if (i == 2) {
                        // Button for Animation Lab at position 3
                        return GestureDetector(
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const AnimationLab(),
                            ),
                          ),
                          child: Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: const Color(0x669B59FF),
                              border: Border.all(
                                color: const Color(0x99FFFFFF),
                                width: 2,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: const Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  CupertinoIcons.sparkles,
                                  color: Colors.white,
                                  size: 28,
                                ),
                                SizedBox(height: 4),
                                Text(
                                  '#3',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }
                      return Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: const Color(0x33000000),
                        ),
                        alignment: Alignment.center,
                        child: Text('#${i + 1}'),
                      );
                    }),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
