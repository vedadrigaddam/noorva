


import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class GuideScreen extends StatelessWidget {
  const GuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: const NoorvaAppBar(
        title: 'Noorva Guide',
        showCenterTitle: true,
        showEditIcon: true,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final h = constraints.maxHeight;
          final w = constraints.maxWidth;

          return Stack(
            fit: StackFit.expand,
            children: [
              Positioned(
                top: 52,
                left: 44,
                right: 44,
                child: PromptBubble(
                  width: w * 0.66,
                  title: 'I see you are ready for\nguidance. I will walk with you\nfrom here. What should we plan\nout first?',
                  subtitle: '',
                  titleSize: 15,
                  titleWeight: FontWeight.w500,
                ),
              ),
              Positioned(
                top: h * 0.34,
                right: w * 0.22,
                child: const ThinkingDots(),
              ),
              Positioned(
                right: -10,
                bottom: bottomInset + 78,
                child: SageCharacter(
                  height: h * 0.54,
                  widthFactor: 1.55,
                  alignment: Alignment.centerRight,
                ),
              ),
              Positioned(
                left: 16,
                right: 16,
                bottom: bottomInset + 16,
                child: const NoorvaInputBar(
                  showGuideButton: false,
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