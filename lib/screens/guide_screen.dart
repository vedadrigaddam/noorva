// import 'package:flutter/material.dart';
// import 'package:flutter_animate/flutter_animate.dart';
// import '../theme/app_theme.dart';
// import '../widgets/common_widgets.dart';

// class GuideScreen extends StatefulWidget {
//   const GuideScreen({super.key});

//   @override
//   State<GuideScreen> createState() => _GuideScreenState();
// }

// class _GuideScreenState extends State<GuideScreen> {
//   final List<Map<String, dynamic>> _messages = [
//     {
//       'text':
//           'I see you are ready for guidance. I will walk with you from here. What should we plan out first?',
//       'isUser': false,
//     },
//   ];

//   final TextEditingController _textController = TextEditingController();
//   final ScrollController _scrollController = ScrollController();
//   bool _isTyping = false;

//   @override
//   void dispose() {
//     _textController.dispose();
//     _scrollController.dispose();
//     super.dispose();
//   }

//   void _sendMessage(String text) {
//     if (text.trim().isEmpty) return;
//     setState(() {
//       _messages.add({'text': text.trim(), 'isUser': true});
//       _isTyping = true;
//     });
//     _textController.clear();
//     _scrollToBottom();

//     // Simulate guide response
//     Future.delayed(const Duration(milliseconds: 1400), () {
//       if (!mounted) return;
//       setState(() {
//         _isTyping = false;
//         _messages.add({
//           'text': _getGuideResponse(text),
//           'isUser': false,
//         });
//       });
//       _scrollToBottom();
//     });
//   }

//   String _getGuideResponse(String input) {
//     final lower = input.toLowerCase();
//     if (lower.contains('marathon') || lower.contains('run')) {
//       return 'A marathon demands respect and structure. Let us begin with your current fitness level and build a plan that honours both ambition and endurance. How many days a week can you train?';
//     } else if (lower.contains('nutrition') || lower.contains('eat')) {
//       return 'What we consume becomes what we are. Tell me your current eating habits and I will help shape a plan that fuels your goals with wisdom.';
//     } else if (lower.contains('sleep') || lower.contains('rest')) {
//       return 'Rest is sacred—the body rebuilds in silence. Let us examine your sleep patterns and craft a recovery strategy worthy of your effort.';
//     }
//     return 'A thoughtful question. The path forward begins with clarity. Share more, and together we will find the way.';
//   }

//   void _scrollToBottom() {
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       if (_scrollController.hasClients) {
//         _scrollController.animateTo(
//           _scrollController.position.maxScrollExtent + 80,
//           duration: const Duration(milliseconds: 350),
//           curve: Curves.easeOut,
//         );
//       }
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final safePadding = MediaQuery.of(context).padding;
//     final screenH = MediaQuery.of(context).size.height;
//     final screenW = MediaQuery.of(context).size.width;

//     return Scaffold(
//       backgroundColor: AppTheme.background,
//       appBar: const NoorvaAppBar(
//         title: 'Noorva Guide',
//         showCenterTitle: true,
//         showEditIcon: true,
//       ),
//       body: Stack(
//         children: [
//           // ── Sage character (background) ────────────────────────────────────
//           Positioned(
//             bottom: 0,
//             left: 0,
//             right: 0,
//             child: Center(
//               child: SageCharacter(height: screenH * 0.50),
//             )
//                 .animate()
//                 .fadeIn(duration: 700.ms, curve: Curves.easeOut)
//                 .slideY(
//                     begin: 0.08,
//                     end: 0,
//                     duration: 700.ms,
//                     curve: Curves.easeOut),
//           ),

//           // ── Messages + Input ───────────────────────────────────────────────
//           SafeArea(
//             child: Column(
//               children: [
//                 // Message list
//                 Expanded(
//                   child: ListView.builder(
//                     controller: _scrollController,
//                     padding: EdgeInsets.fromLTRB(
//                         16, 16, 16, screenH * 0.30),
//                     physics: const BouncingScrollPhysics(),
//                     itemCount:
//                         _messages.length + (_isTyping ? 1 : 0),
//                     itemBuilder: (context, index) {
//                       if (_isTyping && index == _messages.length) {
//                         return _TypingIndicator();
//                       }
//                       final msg = _messages[index];
//                       return ChatBubble(
//                         message: msg['text'] as String,
//                         isUser: msg['isUser'] as bool,
//                       );
//                     },
//                   ),
//                 ),

//                 // Input bar
//                 Container(
//                   decoration: BoxDecoration(
//                     gradient: LinearGradient(
//                       begin: Alignment.topCenter,
//                       end: Alignment.bottomCenter,
//                       colors: [
//                         AppTheme.background.withOpacity(0),
//                         AppTheme.background,
//                       ],
//                       stops: const [0.0, 0.2],
//                     ),
//                   ),
//                   padding: EdgeInsets.fromLTRB(
//                       16, 0, 16, safePadding.bottom + 12),
//                   child: _GuideInputBar(
//                     controller: _textController,
//                     onSend: _sendMessage,
//                   )
//                       .animate()
//                       .fadeIn(duration: 500.ms, delay: 300.ms)
//                       .slideY(
//                           begin: 0.3,
//                           end: 0,
//                           duration: 500.ms,
//                           delay: 300.ms,
//                           curve: Curves.easeOut),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ─── Guide Input Bar (interactive) ────────────────────────────────────────────
// class _GuideInputBar extends StatefulWidget {
//   final TextEditingController controller;
//   final ValueChanged<String> onSend;

//   const _GuideInputBar({
//     required this.controller,
//     required this.onSend,
//   });

//   @override
//   State<_GuideInputBar> createState() => _GuideInputBarState();
// }

// class _GuideInputBarState extends State<_GuideInputBar> {
//   bool _hasText = false;

//   @override
//   void initState() {
//     super.initState();
//     widget.controller.addListener(() {
//       final has = widget.controller.text.isNotEmpty;
//       if (has != _hasText) setState(() => _hasText = has);
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.fromLTRB(12, 4, 8, 8),
//       decoration: BoxDecoration(
//         color: AppTheme.inputBg,
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(color: AppTheme.borderColor, width: 0.5),
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           // Text field
//           TextField(
//             controller: widget.controller,
//             style: AppTheme.bodyMedium.copyWith(
//               color: AppTheme.primaryText,
//               fontSize: 16,
//             ),
//             decoration: InputDecoration(
//               hintText: 'Ask Noorva Anything',
//               hintStyle: AppTheme.hintStyle,
//               border: InputBorder.none,
//               contentPadding: const EdgeInsets.fromLTRB(4, 10, 4, 4),
//               isDense: true,
//             ),
//             maxLines: 4,
//             minLines: 1,
//             textCapitalization: TextCapitalization.sentences,
//             onSubmitted: widget.onSend,
//           ),
//           // Action buttons
//           Row(
//             children: [
//               _SmallIconBtn(icon: Icons.attach_file_rounded),
//               const Spacer(),
//               AnimatedSwitcher(
//                 duration: const Duration(milliseconds: 200),
//                 child: _hasText
//                     ? GestureDetector(
//                         key: const ValueKey('send'),
//                         onTap: () => widget.onSend(widget.controller.text),
//                         child: Container(
//                           width: 38,
//                           height: 38,
//                           decoration: BoxDecoration(
//                             color: AppTheme.primaryText,
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           child: const Icon(Icons.arrow_upward_rounded,
//                               color: AppTheme.background, size: 20),
//                         ),
//                       )
//                     : Row(
//                         key: const ValueKey('voice'),
//                         children: [
//                           _SmallIconBtn(icon: Icons.mic_none_rounded),
//                           const SizedBox(width: 8),
//                           _SmallIconBtn(icon: Icons.graphic_eq_rounded),
//                         ],
//                       ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _SmallIconBtn extends StatelessWidget {
//   final IconData icon;
//   const _SmallIconBtn({required this.icon});

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {},
//       child: Container(
//         width: 38,
//         height: 38,
//         decoration: BoxDecoration(
//           color: AppTheme.surfaceElevated,
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(color: AppTheme.borderColor, width: 0.5),
//         ),
//         child: Icon(icon, color: AppTheme.secondaryText, size: 20),
//       ),
//     );
//   }
// }

// // ─── Typing Indicator ─────────────────────────────────────────────────────────
// class _TypingIndicator extends StatefulWidget {
//   @override
//   State<_TypingIndicator> createState() => _TypingIndicatorState();
// }

// class _TypingIndicatorState extends State<_TypingIndicator>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _controller;

//   @override
//   void initState() {
//     super.initState();
//     _controller = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 900),
//     )..repeat();
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Align(
//       alignment: Alignment.centerLeft,
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
//         margin: const EdgeInsets.only(bottom: 12),
//         decoration: BoxDecoration(
//           color: AppTheme.cardBg,
//           borderRadius: const BorderRadius.only(
//             topLeft: Radius.circular(18),
//             topRight: Radius.circular(18),
//             bottomRight: Radius.circular(18),
//             bottomLeft: Radius.circular(4),
//           ),
//           border: Border.all(color: AppTheme.borderColor, width: 0.5),
//         ),
//         child: AnimatedBuilder(
//           animation: _controller,
//           builder: (context, _) {
//             return Row(
//               mainAxisSize: MainAxisSize.min,
//               children: List.generate(3, (i) {
//                 final delay = i * 0.3;
//                 final value = ((_controller.value - delay) % 1.0);
//                 final opacity = value < 0.5
//                     ? (value / 0.5)
//                     : 1.0 - ((value - 0.5) / 0.5);
//                 return Container(
//                   margin: const EdgeInsets.symmetric(horizontal: 3),
//                   width: 7,
//                   height: 7,
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     color: AppTheme.secondaryText
//                         .withOpacity(0.3 + opacity * 0.7),
//                   ),
//                 );
//               }),
//             );
//           },
//         ),
//       ),
//     ).animate().fadeIn(duration: 300.ms);
//   }
// }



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