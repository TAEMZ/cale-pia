import 'dart:ui';
import 'package:flutter/material.dart';

class GlassContainer extends StatelessWidget {
  final Widget child;
  final double blur;
  final double opacity;
  final Color color;
  final double borderRadius;
  final EdgeInsetsGeometry? padding;
  final double? width;
  final double? height;
  final BoxBorder? border;
  final bool isWarrior;

  const GlassContainer({
    super.key,
    required this.child,
    this.blur = 10.0,
    this.opacity = 0.1,
    this.color = Colors.white,
    this.borderRadius = 15.0,
    this.padding,
    this.width,
    this.height,
    this.border,
    this.isWarrior = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: isWarrior ? BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: [
          BoxShadow(
            color: Colors.amber.withValues(alpha: 0.1),
            blurRadius: 20,
            spreadRadius: 2,
          ),
        ],
      ) : null,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
          child: Container(
            width: width,
            height: height,
            padding: padding,
            decoration: BoxDecoration(
              color: isWarrior ? Colors.black.withValues(alpha: 0.4) : color.withValues(alpha: opacity),
              borderRadius: BorderRadius.circular(borderRadius),
              border: border ?? (isWarrior 
                  ? Border.all(color: Colors.amber.withValues(alpha: 0.4), width: 1.5)
                  : Border.all(color: color.withValues(alpha: 0.2))),
              gradient: isWarrior ? LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.amber.withValues(alpha: 0.1),
                  Colors.transparent,
                  Colors.red.withValues(alpha: 0.05),
                ],
              ) : null,
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
