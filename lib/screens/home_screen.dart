// // import 'package:flutter/material.dart';
// // import 'package:flutter_animate/flutter_animate.dart';
// // import '../theme/app_theme.dart';
// // import '../widgets/common_widgets.dart';
// // import 'guide_screen.dart';

// // class HomeScreen extends StatefulWidget {
// //   const HomeScreen({super.key});

// //   @override
// //   State<HomeScreen> createState() => _HomeScreenState();
// // }

// // class _HomeScreenState extends State<HomeScreen> {
// //   int _activeDot = 0;

// //   final List<Map<String, String>> _priorityCards = [
// //     {
// //       'label': 'Priority conversation',
// //       'title': 'Help me plan my weekend marathon',
// //       'description':
// //           'A wise choice—preparation shapes endurance. Let us structure your weekend with care.',
// //     },
// //     {
// //       'label': 'Priority conversation',
// //       'title': 'Review my nutrition plan',
// //       'description':
// //           'Fuel shapes performance. Let me help you craft a plan that sustains your goals.',
// //     },
// //     {
// //       'label': 'Priority conversation',
// //       'title': 'Morning mindfulness routine',
// //       'description':
// //           'The mind that begins in stillness endures the days demands with grace.',
// //     },
// //     {
// //       'label': 'Priority conversation',
// //       'title': 'Recovery & sleep strategy',
// //       'description':
// //           'Rest is not weakness—it is the bridge between effort and achievement.',
// //     },
// //   ];

// //   void _navigateToGuide() {
// //     Navigator.push(
// //       context,
// //       PageRouteBuilder(
// //         pageBuilder: (context, animation, secondaryAnimation) =>
// //             const GuideScreen(),
// //         transitionsBuilder: (context, animation, secondaryAnimation, child) {
// //           return FadeTransition(
// //             opacity: CurvedAnimation(
// //                 parent: animation, curve: Curves.easeInOut),
// //             child: child,
// //           );
// //         },
// //         transitionDuration: const Duration(milliseconds: 350),
// //       ),
// //     );
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final safePadding = MediaQuery.of(context).padding;
// //     final screenH = MediaQuery.of(context).size.height;

// //     return Scaffold(
// //       backgroundColor: AppTheme.background,
// //       appBar: const NoorvaAppBar(),
// //       body: Stack(
// //         children: [
// //           // ── Sage character background ──────────────────────────────────────
// //           Positioned(
// //             bottom: 80,
// //             left: 0,
// //             right: 0,
// //             child: Center(
// //               child: SageCharacter(height: screenH * 0.42),
// //             ),
// //           ),

// //           // ── Scrollable foreground ──────────────────────────────────────────
// //           SafeArea(
// //             child: Column(
// //               children: [
// //                 Expanded(
// //                   child: SingleChildScrollView(
// //                     padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
// //                     physics: const BouncingScrollPhysics(),
// //                     child: Column(
// //                       children: [
// //                         // Greeting card
// //                         GreetingCard(
// //                           name: 'Rakesh',
// //                           subtitle:
// //                               'You need to look into your weekend marathon training plan',
// //                         ),
// //                         SizedBox(height: screenH * 0.30),
// //                       ],
// //                     ),
// //                   ),
// //                 ),

// //                 // ── Priority card + Input (fixed at bottom) ────────────────
// //                 Container(
// //                   decoration: BoxDecoration(
// //                     gradient: LinearGradient(
// //                       begin: Alignment.topCenter,
// //                       end: Alignment.bottomCenter,
// //                       colors: [
// //                         AppTheme.background.withOpacity(0),
// //                         AppTheme.background,
// //                       ],
// //                       stops: const [0.0, 0.25],
// //                     ),
// //                   ),
// //                   padding: EdgeInsets.fromLTRB(
// //                       16, 0, 16, safePadding.bottom + 12),
// //                   child: Column(
// //                     mainAxisSize: MainAxisSize.min,
// //                     children: [
// //                       // Swipeable priority card
// //                       _SwipeablePriorityCard(
// //                         cards: _priorityCards,
// //                         activeDot: _activeDot,
// //                         onDotChanged: (i) =>
// //                             setState(() => _activeDot = i),
// //                         onTap: _navigateToGuide,
// //                       )
// //                           .animate()
// //                           .fadeIn(
// //                               duration: 600.ms,
// //                               delay: 200.ms,
// //                               curve: Curves.easeOut)
// //                           .slideY(
// //                               begin: 0.2,
// //                               end: 0,
// //                               duration: 600.ms,
// //                               delay: 200.ms,
// //                               curve: Curves.easeOut),
// //                       const SizedBox(height: 10),
// //                       // Input bar
// //                       NoorvaInputBar()
// //                           .animate()
// //                           .fadeIn(
// //                               duration: 500.ms,
// //                               delay: 350.ms,
// //                               curve: Curves.easeOut)
// //                           .slideY(
// //                               begin: 0.3,
// //                               end: 0,
// //                               duration: 500.ms,
// //                               delay: 350.ms,
// //                               curve: Curves.easeOut),
// //                     ],
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // // ─── Swipeable Priority Card ───────────────────────────────────────────────────
// // class _SwipeablePriorityCard extends StatefulWidget {
// //   final List<Map<String, String>> cards;
// //   final int activeDot;
// //   final ValueChanged<int> onDotChanged;
// //   final VoidCallback onTap;

// //   const _SwipeablePriorityCard({
// //     required this.cards,
// //     required this.activeDot,
// //     required this.onDotChanged,
// //     required this.onTap,
// //   });

// //   @override
// //   State<_SwipeablePriorityCard> createState() =>
// //       _SwipeablePriorityCardState();
// // }

// // class _SwipeablePriorityCardState extends State<_SwipeablePriorityCard> {
// //   late PageController _pageController;

// //   @override
// //   void initState() {
// //     super.initState();
// //     _pageController = PageController();
// //   }

// //   @override
// //   void dispose() {
// //     _pageController.dispose();
// //     super.dispose();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return SizedBox(
// //       height: 165,
// //       child: PageView.builder(
// //         controller: _pageController,
// //         itemCount: widget.cards.length,
// //         physics: const BouncingScrollPhysics(),
// //         onPageChanged: widget.onDotChanged,
// //         itemBuilder: (context, index) {
// //           final card = widget.cards[index];
// //           return Padding(
// //             padding: const EdgeInsets.symmetric(horizontal: 1),
// //             child: PriorityCard(
// //               label: card['label']!,
// //               title: card['title']!,
// //               description: card['description']!,
// //               totalDots: widget.cards.length,
// //               activeDot: widget.activeDot,
// //               onTap: widget.onTap,
// //             ),
// //           );
// //         },
// //       ),
// //     );
// //   }
// // }

// import 'package:flutter/material.dart';
// import 'package:flutter_animate/flutter_animate.dart';
// import '../theme/app_theme.dart';
// import '../widgets/common_widgets.dart';
// import 'guide_screen.dart';

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   int _activeDot = 0;

//   final List<Map<String, String>> _priorityCards = [
//     {
//       'label': 'Priority conversation',
//       'title': 'Help me plan my weekend marathon',
//       'description':
//           'A wise choice—preparation shapes endurance. Let us structure your weekend with care.',
//     },
//     {
//       'label': 'Priority conversation',
//       'title': 'Review my nutrition plan',
//       'description':
//           'Fuel shapes performance. Let me help you craft a plan that sustains your goals.',
//     },
//     {
//       'label': 'Priority conversation',
//       'title': 'Morning mindfulness routine',
//       'description':
//           'The mind that begins in stillness endures the days demands with grace.',
//     },
//     {
//       'label': 'Priority conversation',
//       'title': 'Recovery & sleep strategy',
//       'description':
//           'Rest is not weakness—it is the bridge between effort and achievement.',
//     },
//   ];

//   void _navigateToGuide() {
//     Navigator.push(
//       context,
//       PageRouteBuilder(
//         pageBuilder: (context, animation, secondaryAnimation) =>
//             const GuideScreen(),
//         transitionsBuilder: (context, animation, secondaryAnimation, child) {
//           return FadeTransition(
//             opacity: CurvedAnimation(
//                 parent: animation, curve: Curves.easeInOut),
//             child: child,
//           );
//         },
//         transitionDuration: const Duration(milliseconds: 350),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final safePadding = MediaQuery.of(context).padding;
//     final screenH = MediaQuery.of(context).size.height;

//     return Scaffold(
//       backgroundColor: AppTheme.background,
//       appBar: const NoorvaAppBar(),
//       body: Stack(
//         children: [
//           // ── Sage character background ──────────────────────────────────────
//           Positioned(
//             bottom: 80,
//             left: 0,
//             right: 0,
//             child: Center(
//               child: SageCharacter(height: screenH * 0.42),
//             ),
//           ),

//           // ── Scrollable foreground ──────────────────────────────────────────
//           SafeArea(
//             child: Column(
//               children: [
//                 Expanded(
//                   child: SingleChildScrollView(
//                     padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
//                     physics: const BouncingScrollPhysics(),
//                     child: Column(
//                       children: [
//                         // Greeting card
//                         GreetingCard(
//                           name: 'Rakesh',
//                           subtitle:
//                               'You need to look into your weekend marathon training plan',
//                         ),
//                         SizedBox(height: screenH * 0.30),
//                       ],
//                     ),
//                   ),
//                 ),

//                 // ── Priority card + Input (fixed at bottom) ────────────────
//                 Container(
//                   decoration: BoxDecoration(
//                     gradient: LinearGradient(
//                       begin: Alignment.topCenter,
//                       end: Alignment.bottomCenter,
//                       colors: [
//                         AppTheme.background.withOpacity(0),
//                         AppTheme.background,
//                       ],
//                       stops: const [0.0, 0.25],
//                     ),
//                   ),
//                   padding: EdgeInsets.fromLTRB(
//                       16, 0, 16, safePadding.bottom + 12),
//                   child: Column(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       // Swipeable priority card
//                       _SwipeablePriorityCard(
//                         cards: _priorityCards,
//                         activeDot: _activeDot,
//                         onDotChanged: (i) =>
//                             setState(() => _activeDot = i),
//                         onTap: _navigateToGuide,
//                       )
//                           .animate()
//                           .fadeIn(
//                               duration: 600.ms,
//                               delay: 200.ms,
//                               curve: Curves.easeOut)
//                           .slideY(
//                               begin: 0.2,
//                               end: 0,
//                               duration: 600.ms,
//                               delay: 200.ms,
//                               curve: Curves.easeOut),
//                       const SizedBox(height: 10),
//                       // Input bar
//                       NoorvaInputBar()
//                           .animate()
//                           .fadeIn(
//                               duration: 500.ms,
//                               delay: 350.ms,
//                               curve: Curves.easeOut)
//                           .slideY(
//                               begin: 0.3,
//                               end: 0,
//                               duration: 500.ms,
//                               delay: 350.ms,
//                               curve: Curves.easeOut),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ─── Swipeable Priority Card ───────────────────────────────────────────────────
// class _SwipeablePriorityCard extends StatefulWidget {
//   final List<Map<String, String>> cards;
//   final int activeDot;
//   final ValueChanged<int> onDotChanged;
//   final VoidCallback onTap;

//   const _SwipeablePriorityCard({
//     required this.cards,
//     required this.activeDot,
//     required this.onDotChanged,
//     required this.onTap,
//   });

//   @override
//   State<_SwipeablePriorityCard> createState() =>
//       _SwipeablePriorityCardState();
// }

// class _SwipeablePriorityCardState extends State<_SwipeablePriorityCard> {
//   late PageController _pageController;

//   @override
//   void initState() {
//     super.initState();
//     _pageController = PageController();
//   }

//   @override
//   void dispose() {
//     _pageController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: 210,
//       child: PageView.builder(
//         controller: _pageController,
//         itemCount: widget.cards.length,
//         physics: const BouncingScrollPhysics(),
//         onPageChanged: widget.onDotChanged,
//         itemBuilder: (context, index) {
//           final card = widget.cards[index];
//           return Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 1),
//             child: PriorityCard(
//               label: card['label']!,
//               title: card['title']!,
//               description: card['description']!,
//               totalDots: widget.cards.length,
//               activeDot: widget.activeDot,
//               onTap: widget.onTap,
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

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
