
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'guide_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}





class _HomeScreenState extends State<HomeScreen> {
  void _navigateToGuide() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const GuideScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: const NoorvaAppBar(),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final h = constraints.maxHeight;
          final w = constraints.maxWidth;

          return Stack(
            fit: StackFit.expand,
            children: [
              /// Greeting card
              Positioned(
                top: 95,
                left: 28,
                child: PromptBubble(
                  width: w * 0.66,
                  title: 'Hey Rakesh',
                  subtitle:
                      'You need to look into your\nweekend marathon training\nplan',
                  titleSize: 18,
                ),
              ),

              /// dots
              Positioned(
                top: h * 0.39,
                right: 118,
                child: const ThinkingDots(),
              ),

              /// character
              Positioned(
                right: -12,
                bottom: 120,
                child: SageCharacter(
                  height: h * 0.48,
                  widthFactor: 1.65,
                  alignment: Alignment.centerRight,
                ),
              ),

              /// priority card
              Positioned(
                left: 16,
                right: 16,
                bottom: bottom + 86,
                child: PriorityCard(
                  label: 'Priority conversation',
                  title: 'Help me plan my weekend\nmarathon',
                  description:
                      'A wise choice—preparation shapes endurance.\nLet us structure your weekend with care.',
                  totalDots: 4,
                  activeDot: 0,
                  onTap: _navigateToGuide,
                ),
              ),

              /// input bar
              Positioned(
                left: 16,
                right: 16,
                bottom: bottom + 12,
                child: const NoorvaInputBar(
                  showGuideButton: true,
                  hintText: 'Ask Noorva Anything',
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
