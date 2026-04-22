// import 'package:flutter/material.dart';
// import 'package:flutter_animate/flutter_animate.dart';
// import '../theme/app_theme.dart';

// // ─── Top App Bar ───────────────────────────────────────────────────────────────
// class NoorvaAppBar extends StatelessWidget implements PreferredSizeWidget {
//   final String? title;
//   final bool showCenterTitle;
//   final bool showEditIcon;

//   const NoorvaAppBar({
//     super.key,
//     this.title,
//     this.showCenterTitle = false,
//     this.showEditIcon = false,
//   });

//   @override
//   Size get preferredSize => const Size.fromHeight(56);

//   @override
//   Widget build(BuildContext context) {
//     return AppBar(
//       backgroundColor: AppTheme.background,
//       elevation: 0,
//       leadingWidth: 56,
//       leading: Padding(
//         padding: const EdgeInsets.only(left: 16),
//         child: _IconButton(
//           icon: Icons.menu_rounded,
//           onTap: () {},
//         ),
//       ),
//       title:
//           showCenterTitle && title != null ? _GuidePill(title: title!) : null,
//       centerTitle: true,
//       actions: [
//         Padding(
//           padding: const EdgeInsets.only(right: 16),
//           child: showEditIcon
//               ? _IconButton(icon: Icons.edit_square, onTap: () {})
//               : _NotificationButton(),
//         ),
//       ],
//     );
//   }
// }

// class _GuidePill extends StatelessWidget {
//   final String title;
//   const _GuidePill({required this.title});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
//       decoration: BoxDecoration(
//         color: AppTheme.surfaceElevated,
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(color: AppTheme.borderColor, width: 0.5),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           const Icon(Icons.lightbulb_outline_rounded,
//               size: 14, color: AppTheme.secondaryText),
//           const SizedBox(width: 6),
//           Text(
//             title,
//             style: AppTheme.bodySmall.copyWith(
//               color: AppTheme.primaryText,
//               fontWeight: FontWeight.w500,
//               fontSize: 14,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _IconButton extends StatelessWidget {
//   final IconData icon;
//   final VoidCallback onTap;
//   const _IconButton({required this.icon, required this.onTap});

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         width: 40,
//         height: 40,
//         decoration: BoxDecoration(
//           color: AppTheme.surfaceElevated,
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(color: AppTheme.borderColor, width: 0.5),
//         ),
//         child: Icon(icon, color: AppTheme.primaryText, size: 20),
//       ),
//     );
//   }
// }

// class _NotificationButton extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {},
//       child: Stack(
//         clipBehavior: Clip.none,
//         children: [
//           Container(
//             width: 40,
//             height: 40,
//             decoration: BoxDecoration(
//               color: AppTheme.surfaceElevated,
//               borderRadius: BorderRadius.circular(12),
//               border: Border.all(color: AppTheme.borderColor, width: 0.5),
//             ),
//             child: const Icon(Icons.notifications_none_rounded,
//                 color: AppTheme.primaryText, size: 20),
//           ),
//           Positioned(
//             top: 8,
//             right: 8,
//             child: Container(
//               width: 7,
//               height: 7,
//               decoration: const BoxDecoration(
//                 color: AppTheme.redAccent,
//                 shape: BoxShape.circle,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ─── Greeting Card ─────────────────────────────────────────────────────────────
// class GreetingCard extends StatelessWidget {
//   final String name;
//   final String subtitle;

//   const GreetingCard({
//     super.key,
//     required this.name,
//     required this.subtitle,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
//       decoration: BoxDecoration(
//         color: AppTheme.cardBg,
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(color: AppTheme.borderColor, width: 0.5),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text('Hey $name', style: AppTheme.headingLarge),
//           const SizedBox(height: 6),
//           Text(subtitle, style: AppTheme.bodyMedium),
//         ],
//       ),
//     )
//         .animate()
//         .fadeIn(duration: 500.ms, curve: Curves.easeOut)
//         .slideY(begin: -0.1, end: 0, duration: 500.ms, curve: Curves.easeOut);
//   }
// }

// // ─── Priority Conversation Card ────────────────────────────────────────────────
// class PriorityCard extends StatelessWidget {
//   final String label;
//   final String title;
//   final String description;
//   final int totalDots;
//   final int activeDot;
//   final VoidCallback? onTap;

//   const PriorityCard({
//     super.key,
//     required this.label,
//     required this.title,
//     required this.description,
//     this.totalDots = 4,
//     this.activeDot = 0,
//     this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         width: double.infinity,
//         padding: const EdgeInsets.all(20),
//         decoration: BoxDecoration(
//           color: AppTheme.cardBg,
//           borderRadius: BorderRadius.circular(20),
//           border: Border.all(color: AppTheme.borderColor, width: 0.5),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Badge
//             Container(
//               padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
//               decoration: BoxDecoration(
//                 color: AppTheme.priorityBadge,
//                 borderRadius: BorderRadius.circular(20),
//                 border: Border.all(color: AppTheme.borderColor, width: 0.5),
//               ),
//               child: Text(label, style: AppTheme.labelSmall),
//             ),
//             const SizedBox(height: 14),
//             // Title + Arrow
//             Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Expanded(
//                   child: Text(title, style: AppTheme.headingMedium),
//                 ),
//                 const SizedBox(width: 8),
//                 Container(
//                   width: 32,
//                   height: 32,
//                   decoration: BoxDecoration(
//                     color: AppTheme.surfaceElevated,
//                     borderRadius: BorderRadius.circular(8),
//                     border: Border.all(color: AppTheme.borderColor, width: 0.5),
//                   ),
//                   child: const Icon(Icons.arrow_outward_rounded,
//                       size: 16, color: AppTheme.primaryText),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 8),
//             Text(description, style: AppTheme.bodySmall),
//             const SizedBox(height: 16),
//             // Dot indicators
//             Row(
//               children: List.generate(totalDots, (i) {
//                 final isActive = i == activeDot;
//                 return AnimatedContainer(
//                   duration: const Duration(milliseconds: 300),
//                   margin: const EdgeInsets.only(right: 5),
//                   width: isActive ? 18 : 6,
//                   height: 6,
//                   decoration: BoxDecoration(
//                     color: isActive ? AppTheme.dotActive : AppTheme.dotInactive,
//                     borderRadius: BorderRadius.circular(3),
//                   ),
//                 );
//               }),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ─── Bottom Input Bar ──────────────────────────────────────────────────────────
// class NoorvaInputBar extends StatelessWidget {
//   final bool showGuideButton;
//   final String hintText;

//   const NoorvaInputBar({
//     super.key,
//     this.showGuideButton = true,
//     this.hintText = 'Ask Noorva Anything',
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
//       decoration: BoxDecoration(
//         color: AppTheme.inputBg,
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(color: AppTheme.borderColor, width: 0.5),
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           // Hint text row
//           Align(
//             alignment: Alignment.centerLeft,
//             child: Padding(
//               padding: const EdgeInsets.only(left: 4, bottom: 10),
//               child: Text(hintText, style: AppTheme.hintStyle),
//             ),
//           ),
//           // Action buttons row
//           Row(
//             children: [
//               _ActionIcon(icon: Icons.attach_file_rounded),
//               if (showGuideButton) ...[
//                 const SizedBox(width: 8),
//                 _GuideChip(),
//               ],
//               const Spacer(),
//               _ActionIcon(icon: Icons.mic_none_rounded),
//               const SizedBox(width: 8),
//               _ActionIcon(icon: Icons.graphic_eq_rounded),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _ActionIcon extends StatelessWidget {
//   final IconData icon;
//   const _ActionIcon({required this.icon});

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

// class _GuideChip extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {},
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
//         decoration: BoxDecoration(
//           color: AppTheme.surfaceElevated,
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(color: AppTheme.borderColor, width: 0.5),
//         ),
//         child: Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             const Icon(Icons.lightbulb_outline_rounded,
//                 size: 14, color: AppTheme.secondaryText),
//             const SizedBox(width: 6),
//             Text(
//               'Guide',
//               style: AppTheme.bodySmall.copyWith(
//                 color: AppTheme.primaryText,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//             const SizedBox(width: 4),
//             const Icon(Icons.keyboard_arrow_down_rounded,
//                 size: 16, color: AppTheme.secondaryText),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ─── Chat Bubble ───────────────────────────────────────────────────────────────
// class ChatBubble extends StatelessWidget {
//   final String message;
//   final bool isUser;

//   const ChatBubble({
//     super.key,
//     required this.message,
//     this.isUser = false,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Align(
//       alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
//       child: Container(
//         constraints: BoxConstraints(
//           maxWidth: MediaQuery.of(context).size.width * 0.78,
//         ),
//         padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
//         margin: const EdgeInsets.only(bottom: 12),
//         decoration: BoxDecoration(
//           color: isUser ? AppTheme.surfaceElevated : AppTheme.cardBg,
//           borderRadius: BorderRadius.only(
//             topLeft: const Radius.circular(18),
//             topRight: const Radius.circular(18),
//             bottomLeft: Radius.circular(isUser ? 18 : 4),
//             bottomRight: Radius.circular(isUser ? 4 : 18),
//           ),
//           border: Border.all(color: AppTheme.borderColor, width: 0.5),
//         ),
//         child: Text(message,
//             style: AppTheme.bodyMedium.copyWith(
//               color: AppTheme.primaryText,
//               fontSize: 15,
//               height: 1.55,
//             )),
//       ),
//     )
//         .animate()
//         .fadeIn(duration: 400.ms)
//         .slideY(begin: 0.15, end: 0, duration: 400.ms, curve: Curves.easeOut);
//   }
// }

// // ─── Sage Character Widget (Placeholder) ───────────────────────────────────────
// class SageCharacter extends StatefulWidget {
//   final double height;
//   const SageCharacter({super.key, this.height = 320});

//   @override
//   State<SageCharacter> createState() => _SageCharacterState();
// }

// class _SageCharacterState extends State<SageCharacter>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _controller;
//   late Animation<double> _floatAnim;

//   @override
//   void initState() {
//     super.initState();
//     _controller = AnimationController(
//       vsync: this,
//       duration: const Duration(seconds: 3),
//     )..repeat(reverse: true);
//     _floatAnim = Tween<double>(begin: 0, end: -10).animate(
//       CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
//     );
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AnimatedBuilder(
//       animation: _floatAnim,
//       builder: (context, child) {
//         return Transform.translate(
//           offset: Offset(0, _floatAnim.value),
//           child: child,
//         );
//       },
//       child: SizedBox(
//         height: widget.height,
//         width: widget.height * 1.72,
//         child: Align(
//           alignment: Alignment.centerRight,
//           child: Image.asset(
//             'assets/images/noorva_sage.png',
//             height: widget.height,
//             fit: BoxFit.contain,
//           ),
//         ),
//       ),
//     );
//   }
// }

// class _SagePainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final w = size.width;
//     final h = size.height;

//     // Body robe
//     final robePaint = Paint()..color = const Color(0xFF5C3D1E);
//     final robeRect = RRect.fromRectAndRadius(
//       Rect.fromLTWH(w * 0.15, h * 0.38, w * 0.70, h * 0.58),
//       const Radius.circular(12),
//     );
//     canvas.drawRRect(robeRect, robePaint);

//     // Head
//     final headPaint = Paint()..color = const Color(0xFFD4A574);
//     canvas.drawOval(
//       Rect.fromLTWH(w * 0.28, h * 0.05, w * 0.44, h * 0.30),
//       headPaint,
//     );

//     // White hair
//     final hairPaint = Paint()..color = const Color(0xFFE8E8E8);
//     final hairPath = Path()
//       ..moveTo(w * 0.15, h * 0.16)
//       ..quadraticBezierTo(w * 0.10, h * 0.28, w * 0.16, h * 0.42)
//       ..lineTo(w * 0.30, h * 0.34)
//       ..lineTo(w * 0.28, h * 0.14)
//       ..close();
//     canvas.drawPath(hairPath, hairPaint);

//     final hairPath2 = Path()
//       ..moveTo(w * 0.85, h * 0.16)
//       ..quadraticBezierTo(w * 0.90, h * 0.28, w * 0.84, h * 0.42)
//       ..lineTo(w * 0.70, h * 0.34)
//       ..lineTo(w * 0.72, h * 0.14)
//       ..close();
//     canvas.drawPath(hairPath2, hairPaint);

//     // White beard
//     final beardPath = Path()
//       ..moveTo(w * 0.28, h * 0.28)
//       ..lineTo(w * 0.20, h * 0.55)
//       ..quadraticBezierTo(w * 0.50, h * 0.62, w * 0.80, h * 0.55)
//       ..lineTo(w * 0.72, h * 0.28)
//       ..close();
//     canvas.drawPath(beardPath, hairPaint);

//     // Eyes
//     final eyePaint = Paint()..color = const Color(0xFF2C1810);
//     canvas.drawOval(
//         Rect.fromLTWH(w * 0.36, h * 0.16, w * 0.09, h * 0.06), eyePaint);
//     canvas.drawOval(
//         Rect.fromLTWH(w * 0.55, h * 0.16, w * 0.09, h * 0.06), eyePaint);

//     // Staff
//     final staffPaint = Paint()
//       ..color = const Color(0xFF7B5A2A)
//       ..strokeWidth = w * 0.06
//       ..strokeCap = StrokeCap.round;
//     canvas.drawLine(
//       Offset(w * 0.82, h * 0.45),
//       Offset(w * 0.78, h * 0.96),
//       staffPaint,
//     );

//     // Staff top knob
//     canvas.drawCircle(Offset(w * 0.83, h * 0.44), w * 0.07,
//         Paint()..color = const Color(0xFF5C3A10));

//     // Rope belt
//     final ropePaint = Paint()
//       ..color = const Color(0xFF8B7355)
//       ..strokeWidth = 2.5;
//     canvas.drawLine(
//       Offset(w * 0.15, h * 0.60),
//       Offset(w * 0.85, h * 0.60),
//       ropePaint,
//     );
//   }

//   @override
//   bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
// }


import 'dart:ui';

import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

// ─── Reusable Glass Container ─────────────────────────────────────────────────
class GlassPanel extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final BorderRadius borderRadius;
  final Color color;

  const GlassPanel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.borderRadius = const BorderRadius.all(Radius.circular(24)),
    this.color = AppTheme.cardBg,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: color.withOpacity(0.66),
            borderRadius: borderRadius,
            border: Border.all(color: AppTheme.borderColor, width: 0.9),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withOpacity(0.06),
                color.withOpacity(0.72),
              ],
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}

// ─── Top App Bar ───────────────────────────────────────────────────────────────
class NoorvaAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final bool showCenterTitle;
  final bool showEditIcon;

  const NoorvaAppBar({
    super.key,
    this.title,
    this.showCenterTitle = false,
    this.showEditIcon = false,
  });

  @override
  Size get preferredSize => const Size.fromHeight(72);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppTheme.background,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      toolbarHeight: 72,
      leadingWidth: 64,
      leading: Padding(
        padding: const EdgeInsets.only(left: 16, top: 10, bottom: 10),
        child: _CircleActionButton(
          icon: Icons.menu_rounded,
          onTap: () {},
        ),
      ),
      title: showCenterTitle && title != null ? _GuidePill(title: title!) : null,
      centerTitle: true,
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16, top: 10, bottom: 10),
          child: showEditIcon
              ? Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.45),
                      width: 1,
                    ),
                  ),
                  child: _CircleActionButton(
                    icon: Icons.edit_outlined,
                    onTap: () {},
                    size: 34,
                    iconSize: 18,
                  ),
                )
              : const _NotificationButton(),
        ),
      ],
    );
  }
}

class _GuidePill extends StatelessWidget {
  final String title;
  const _GuidePill({required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
      decoration: BoxDecoration(
        color: AppTheme.guideButtonBg,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppTheme.borderColor, width: 0.8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.lightbulb_outline_rounded,
            size: 16,
            color: AppTheme.primaryText,
          ),
          const SizedBox(width: 8),
          Text(
            title,
            style: AppTheme.bodyMedium.copyWith(
              color: AppTheme.primaryText,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _CircleActionButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final double size;
  final double iconSize;

  const _CircleActionButton({
    required this.icon,
    required this.onTap,
    this.size = 40,
    this.iconSize = 20,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: AppTheme.surface.withOpacity(0.7),
          shape: BoxShape.circle,
          border: Border.all(color: AppTheme.borderColor, width: 0.8),
        ),
        child: Icon(icon, color: AppTheme.primaryText, size: iconSize),
      ),
    );
  }
}

class _NotificationButton extends StatelessWidget {
  const _NotificationButton();

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        _CircleActionButton(
          icon: Icons.notifications_none_rounded,
          onTap: () {},
        ),
        Positioned(
          top: 10,
          right: 10,
          child: Container(
            width: 7,
            height: 7,
            decoration: const BoxDecoration(
              color: AppTheme.redAccent,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ],
    );
  }
}

// ─── Prompt Bubble ─────────────────────────────────────────────────────────────
class PromptBubble extends StatelessWidget {
  final String title;
  final String subtitle;
  final double? width;
  final bool centerText;
  final FontWeight titleWeight;
  final double titleSize;

  const PromptBubble({
    super.key,
    required this.title,
    required this.subtitle,
    this.width,
    this.centerText = true,
    this.titleWeight = FontWeight.w700,
    this.titleSize = 18,
  });

  @override
  Widget build(BuildContext context) {
    return GlassPanel(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      borderRadius: BorderRadius.circular(26),
      child: SizedBox(
        width: width,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              textAlign: centerText ? TextAlign.center : TextAlign.left,
              style: AppTheme.headingLarge.copyWith(
                fontSize: titleSize,
                fontWeight: titleWeight,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              textAlign: centerText ? TextAlign.center : TextAlign.left,
              style: AppTheme.bodyMedium.copyWith(
                color: AppTheme.primaryText.withOpacity(0.88),
                fontSize: 14,
                height: 1.18,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Vertical Thinking Dots ────────────────────────────────────────────────────
class ThinkingDots extends StatelessWidget {
  const ThinkingDots({super.key});

  @override
  Widget build(BuildContext context) {
    Widget dot(double size, {bool filled = false}) {
      return Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: filled ? Colors.white.withOpacity(0.08) : Colors.transparent,
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.white.withOpacity(0.26),
            width: 1,
          ),
        ),
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        dot(22, filled: true),
        const SizedBox(height: 10),
        dot(15),
      ],
    );
  }
}

// ─── Priority Card ─────────────────────────────────────────────────────────────
class PriorityCard extends StatelessWidget {
  final String label;
  final String title;
  final String description;
  final int totalDots;
  final int activeDot;
  final VoidCallback? onTap;

  const PriorityCard({
    super.key,
    required this.label,
    required this.title,
    required this.description,
    this.totalDots = 4,
    this.activeDot = 0,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: GlassPanel(
        color: AppTheme.cardBg,
        borderRadius: BorderRadius.circular(26),
        padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: AppTheme.priorityBadge.withOpacity(0.9),
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: AppTheme.borderColor, width: 0.8),
              ),
              child: Text(label, style: AppTheme.labelSmall),
            ),
            const SizedBox(height: 14),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.headingMedium.copyWith(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: AppTheme.surface.withOpacity(0.55),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.arrow_outward_rounded,
                    size: 18,
                    color: AppTheme.primaryText,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppTheme.bodyMedium.copyWith(
                color: AppTheme.primaryText.withOpacity(0.9),
                fontSize: 13,
                height: 1.25,
              ),
            ),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(totalDots, (i) {
                final bool active = i == activeDot;
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: active
                        ? AppTheme.dotActive
                        : AppTheme.dotInactive,
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Bottom Input Bar ──────────────────────────────────────────────────────────
class NoorvaInputBar extends StatelessWidget {
  final bool showGuideButton;
  final String hintText;

  const NoorvaInputBar({
    super.key,
    this.showGuideButton = true,
    this.hintText = 'Ask Noorva Anything',
  });

  @override
  Widget build(BuildContext context) {
    return GlassPanel(
      color: AppTheme.inputBg,
      borderRadius: BorderRadius.circular(24),
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.only(left: 2, bottom: 14),
              child: Text(hintText, style: AppTheme.hintStyle),
            ),
          ),
          Row(
            children: [
              const _ActionIcon(icon: Icons.attach_file_rounded),
              if (showGuideButton) ...[
                const SizedBox(width: 8),
                const _GuideChip(),
              ],
              const Spacer(),
              const _ActionIcon(icon: Icons.mic_none_rounded),
              const SizedBox(width: 8),
              const _ActionIcon(icon: Icons.graphic_eq_rounded),
            ],
          ),
        ],
      ),
    );
  }
}

class _ActionIcon extends StatelessWidget {
  final IconData icon;
  const _ActionIcon({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: AppTheme.surfaceElevated.withOpacity(0.82),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: AppTheme.primaryText, size: 20),
    );
  }
}

class _GuideChip extends StatelessWidget {
  const _GuideChip();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppTheme.guideButtonBg.withOpacity(0.95),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppTheme.borderColor, width: 0.8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.lightbulb_outline_rounded,
            size: 15,
            color: AppTheme.primaryText,
          ),
          const SizedBox(width: 8),
          Text(
            'Guide',
            style: AppTheme.bodyMedium.copyWith(
              color: AppTheme.primaryText,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(width: 4),
          const Icon(
            Icons.keyboard_arrow_down_rounded,
            size: 18,
            color: AppTheme.primaryText,
          ),
        ],
      ),
    );
  }
}

// ─── Sage Character ────────────────────────────────────────────────────────────
class SageCharacter extends StatefulWidget {
  final double height;
  final double widthFactor;
  final Alignment alignment;

  const SageCharacter({
    super.key,
    this.height = 320,
    this.widthFactor = 1.8,
    this.alignment = Alignment.centerRight,
  });

  @override
  State<SageCharacter> createState() => _SageCharacterState();
}

class _SageCharacterState extends State<SageCharacter>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _floatAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2800),
    )..repeat(reverse: true);

    _floatAnim = Tween<double>(begin: 0, end: -8).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _floatAnim,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _floatAnim.value),
          child: child,
        );
      },
      child: SizedBox(
        height: widget.height,
        width: widget.height * widget.widthFactor,
        child: Align(
          alignment: widget.alignment,
          child: Image.asset(
            'assets/images/noorva_sage.png',
            height: widget.height,
            fit: BoxFit.contain,
            filterQuality: FilterQuality.high,
          ),
        ),
      ),
    );
  }
}