import 'package:flutter/material.dart';

import '../../app/theme.dart';
import 'rider_surfaces.dart';

/// Layout spec for a floating sticker badge.
class ArgonStickerSpec {
  const ArgonStickerSpec({
    required this.id,
    required this.alignment,
    required this.rotationDegrees,
    required this.zIndex,
    required this.phaseOffset,
    required this.driftSpeed,
    required this.child,
    this.semanticLabel,
  });

  final String id;
  final Alignment alignment;
  final double rotationDegrees;
  final double zIndex;
  final double phaseOffset;
  final double driftSpeed;
  final Widget child;
  final String? semanticLabel;
}

/// Decorative badge container.
class DieCutStickerWidget extends StatelessWidget {
  const DieCutStickerWidget({
    super.key,
    required this.child,
    this.rotationDegrees = 0,
    this.backgroundColor = Colors.white,
    this.borderRadius = 999,
    this.borderWidth = 2.5,
    this.padding = const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    this.semanticLabel,
  });

  /// Short text badge variant.
  factory DieCutStickerWidget.speechBubble({
    Key? key,
    required String text,
    Color backgroundColor = RiderColors.accent,
    Color textColor = Colors.white,
    double rotationDegrees = 0,
    IconData? leadingIcon,
  }) {
    return DieCutStickerWidget(
      key: key,
      rotationDegrees: rotationDegrees,
      backgroundColor: backgroundColor,
      borderRadius: 999,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      semanticLabel: text,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (leadingIcon != null) ...[
            Icon(leadingIcon, size: 14, color: textColor),
            const SizedBox(width: 5),
          ],
          Flexible(
            child: Text(
              text,
              style: TextStyle(
                fontFamily: RiderTypography.family,
                fontSize: 12,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.2,
                color: textColor,
                height: 1.1,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Icon badge variant with optional label.
  factory DieCutStickerWidget.iconCutout({
    Key? key,
    required IconData icon,
    required Color fill,
    required Color iconColor,
    String? badgeText,
    double rotationDegrees = 0,
    double size = 44,
    String? semanticLabel,
  }) {
    return DieCutStickerWidget(
      key: key,
      rotationDegrees: rotationDegrees,
      backgroundColor: fill,
      borderRadius: badgeText != null ? 16 : 15,
      padding: badgeText != null
          ? const EdgeInsets.symmetric(horizontal: 10, vertical: 7)
          : EdgeInsets.all((size - 22) / 2),
      semanticLabel: semanticLabel ?? badgeText,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 24,
            height: 24,
            child: Icon(icon, size: 18, color: iconColor),
          ),
          if (badgeText != null) ...[
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                badgeText,
                style: TextStyle(
                  fontFamily: RiderTypography.family,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.2,
                  color: iconColor,
                  height: 1.1,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  final Widget child;
  final double rotationDegrees;
  final Color backgroundColor;
  final double borderRadius;
  final double borderWidth;
  final EdgeInsetsGeometry padding;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final decorated = DecoratedBox(
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(RiderRadii.control),
        border: Border.all(
          color: backgroundColor == RiderColors.accent
              ? RiderColors.accentPressed
              : RiderColors.border,
        ),
        boxShadow: RiderShadows.ambient,
      ),
      child: Padding(padding: padding, child: child),
    );

    if (semanticLabel == null) return ExcludeSemantics(child: decorated);
    return Semantics(
      label: semanticLabel,
      child: ExcludeSemantics(child: decorated),
    );
  }
}

/// Courier icon badge.
class LiquidGlassOrb extends StatelessWidget {
  const LiquidGlassOrb({
    super.key,
    this.size = 44,
    this.blurSigma = 0.0,
    this.onTap,
    this.rippleProgress = 0,
    this.child,
    this.semanticLabel = 'Bagoo Rider badge',
  });

  final double size;
  final double blurSigma;
  final VoidCallback? onTap;
  final double rippleProgress;
  final Widget? child;
  final String semanticLabel;

  @override
  Widget build(BuildContext context) {
    final badge = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: RiderColors.surface,
        borderRadius: BorderRadius.circular(RiderRadii.control),
        border: Border.all(color: RiderColors.border),
        boxShadow: RiderShadows.ambient,
      ),
      child: Center(
        child:
            child ??
            Icon(
              Icons.two_wheeler_rounded,
              size: size * 0.44,
              color: RiderColors.accent,
            ),
      ),
    );

    if (onTap == null) {
      return Semantics(label: semanticLabel, child: badge);
    }
    return Semantics(
      button: true,
      label: semanticLabel,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: badge,
      ),
    );
  }
}

/// Animated strikethrough headline component.
class AnimatedStrikeText extends StatelessWidget {
  const AnimatedStrikeText({
    super.key,
    this.line1 = 'Go beyond the',
    this.struckWord = 'ordinary',
    this.replacementWord = 'every route',
    this.line3 = 'to deliver every parcel right',
    this.headlineOpacity = 1.0,
    this.strikeProgress = 1.0,
    this.revealScale = 1.0,
  });

  final String line1;
  final String struckWord;
  final String replacementWord;
  final String line3;
  final double headlineOpacity;
  final double strikeProgress;
  final double revealScale;

  @override
  Widget build(BuildContext context) {
    const baseStyle = TextStyle(
      fontFamily: RiderTypography.family,
      fontSize: 26,
      fontWeight: FontWeight.w600,
      height: 1.25,
      letterSpacing: -0.6,
      color: RiderColors.ink,
    );
    final mutedStyle = baseStyle.copyWith(color: RiderColors.slateMuted);

    return Opacity(
      opacity: headlineOpacity.clamp(0.0, 1.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(line1, textAlign: TextAlign.center, style: baseStyle),
          const SizedBox(height: 2),
          Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 2,
            children: [
              CustomPaint(
                foregroundPainter: _AnimatedStrikePainter(
                  progress: strikeProgress.clamp(0.0, 1.0),
                  color: RiderColors.accent,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: Text(
                    struckWord,
                    style: baseStyle.copyWith(
                      color: RiderColors.ink.withValues(alpha: 0.52),
                    ),
                  ),
                ),
              ),
              Transform.scale(
                scale: revealScale.clamp(0.0, 1.25),
                child: Opacity(
                  opacity: revealScale.clamp(0.0, 1.0),
                  child: Text(
                    replacementWord,
                    style: baseStyle.copyWith(
                      fontWeight: FontWeight.w800,
                      color: RiderColors.ink,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(line3, textAlign: TextAlign.center, style: mutedStyle),
        ],
      ),
    );
  }
}

class _AnimatedStrikePainter extends CustomPainter {
  const _AnimatedStrikePainter({required this.progress, required this.color});

  final double progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0) return;
    final y = size.height * 0.54;
    final start = Offset(0, y);
    final end = Offset(size.width * progress, y);
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(start, end, paint);
  }

  @override
  bool shouldRepaint(covariant _AnimatedStrikePainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.color != color;
}

/// Primary action button with optional trailing icon.
class ArgonPillButton extends StatelessWidget {
  const ArgonPillButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.widthFactor,
    this.backgroundColor = RiderColors.accent,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final double? widthFactor;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    final pill = RiderPressFeedback(
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(RiderRadii.control),
          boxShadow: onPressed == null ? const [] : RiderShadows.ambient,
        ),
        child: FilledButton(
          onPressed: onPressed,
          style: FilledButton.styleFrom(
            minimumSize: const Size(0, 56),
            backgroundColor: backgroundColor,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(RiderRadii.control),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: Text(
                  label,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontFamily: RiderTypography.family,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                    letterSpacing: -0.2,
                  ),
                ),
              ),
              if (icon != null) ...[
                const SizedBox(width: 8),
                Icon(icon, size: 19, color: Colors.white),
              ],
            ],
          ),
        ),
      ),
    );
    if (widthFactor == null) return pill;
    return FractionallySizedBox(widthFactor: widthFactor, child: pill);
  }
}

/// Compact header banner displaying courier badges and an optional action.
class ArgonPageCluster extends StatelessWidget {
  const ArgonPageCluster({
    super.key,
    required this.pillText,
    required this.secondaryStickerText,
    required this.primaryIcon,
    this.secondaryIcon = Icons.verified_rounded,
    this.trailingAction,
  });

  final String pillText;
  final String secondaryStickerText;
  final IconData primaryIcon;
  final IconData secondaryIcon;
  final Widget? trailingAction;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        const LiquidGlassOrb(
          size: 40,
          blurSigma: 12,
          semanticLabel: 'Bagoo Argon badge',
        ),
        DieCutStickerWidget.speechBubble(
          text: pillText,
          backgroundColor: RiderColors.accent,
          rotationDegrees: 0,
          leadingIcon: primaryIcon,
        ),
        DieCutStickerWidget.speechBubble(
          text: secondaryStickerText,
          backgroundColor: const Color(0xFFFFFDF7),
          textColor: RiderColors.ink,
          rotationDegrees: 0,
          leadingIcon: secondaryIcon,
        ),
        ?trailingAction,
      ],
    );
  }
}
