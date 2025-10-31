import 'package:flutter/material.dart';
import '../core/theme/theme.dart';

class GradientLine extends StatelessWidget {
  final double height;
  final EdgeInsetsGeometry? margin;
  final List<Color>? colors;
  final bool fadeEnds;

  const GradientLine({
    super.key,
    this.height = 1,
    this.margin,
    this.colors,
    this.fadeEnds = true,
  });

  @override
  Widget build(BuildContext context) {
    if (fadeEnds) {
      return Container(
        height: height,
        margin: margin,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: colors ??
                [
                  Colors.transparent,
                  AppColors.primary.withValues(alpha: 0.6),
                  AppColors.primaryLight.withValues(alpha: 0.8),
                  AppColors.primary.withValues(alpha: 0.6),
                  Colors.transparent,
                ],
            stops: const [0.0, 0.2, 0.5, 0.8, 1.0],
          ),
        ),
      );
    }

    return Container(
      height: height,
      margin: margin,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: colors ?? [AppColors.primary, AppColors.primaryLight],
        ),
      ),
    );
  }
}

/// Vertical gradient line
class VerticalGradientLine extends StatelessWidget {
  final double width;
  final double? height;
  final EdgeInsetsGeometry? margin;
  final List<Color>? colors;
  final bool fadeEnds;

  const VerticalGradientLine({
    super.key,
    this.width = 1,
    this.height,
    this.margin,
    this.colors,
    this.fadeEnds = true,
  });

  @override
  Widget build(BuildContext context) {
    if (fadeEnds) {
      return Container(
        width: width,
        height: height,
        margin: margin,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: colors ??
                [
                  Colors.transparent,
                  AppColors.primary.withValues(alpha: 0.6),
                  AppColors.primaryLight.withValues(alpha: 0.8),
                  AppColors.primary.withValues(alpha: 0.6),
                  Colors.transparent,
                ],
            stops: const [0.0, 0.2, 0.5, 0.8, 1.0],
          ),
        ),
      );
    }

    return Container(
      width: width,
      height: height,
      margin: margin,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: colors ?? [AppColors.primary, AppColors.primaryLight],
        ),
      ),
    );
  }
}
