import 'package:flutter/material.dart';
import 'package:push_notification/constants/border_radius_constant.dart';

class CustomInkWelWidget extends StatelessWidget {
  const CustomInkWelWidget({
    super.key,
    this.onTap,
    this.onLongPress,
    this.borderRadius,
    this.splashColor,
    this.color,
    this.elevation,
    this.gradient,
    required this.child,
    this.height,
    this.width,
  });

  final Widget child;
  final GestureTapCallback? onTap;
  final GestureTapCallback? onLongPress;
  final BorderRadius? borderRadius;
  final Color? splashColor;
  final Color? color;
  final double? elevation;
  final Gradient? gradient;
  final double? height;
  final double? width;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.circular(BorderRadiusConstant.defaultRadius),
      child: Material(
        color: color ?? Colors.transparent,
        elevation: elevation ?? 0,
        child: InkWell(
          splashColor: splashColor ?? Colors.transparent,
          onLongPress: onLongPress,
          onTap: onTap,
          child: Ink(height: height, width: width, decoration: BoxDecoration(gradient: gradient), child: child),
        ),
      ),
    );
  }
}
