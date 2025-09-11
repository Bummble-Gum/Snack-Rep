import 'package:flutter/material.dart';
import 'package:snack_rep/logic/utilities/widget_list_spacing.dart';

class DoubleValueCircularIndicator extends StatelessWidget {
  final double outerValue;
  final double outerMax;
  final Color outerColor;
  final IconData outerIcon;

  final double innerValue;
  final double innerMax;
  final Color innerColor;
  final IconData innerIcon;

  final String targetValue;

  final Color? textColor;
  final Color? backgroundColor;

  final double size;
  final StrokeCap strokeCap;
  final double strokeWidth;

  const DoubleValueCircularIndicator({
    super.key,
    required this.outerValue,
    required this.outerMax,
    required this.outerColor,
    required this.outerIcon,
    required this.innerValue,
    required this.innerMax,
    required this.innerColor,
    required this.innerIcon,
    required this.targetValue,
    this.textColor,
    this.backgroundColor,
    this.size = 170,
    this.strokeCap = StrokeCap.round,
    this.strokeWidth = 12,
  });

  @override
  Widget build(BuildContext context) {
    double outerProgress = (outerValue / outerMax).clamp(0.0, 1.0);
    double innerProgress = (innerValue / innerMax).clamp(0.0, 1.0);

    return Container(
      height: size,
      width: size,
      color: backgroundColor,
      child: Stack(
        alignment: Alignment.center,
        children: [
          _buildCircle(context, size - strokeWidth, outerProgress, outerColor),
          _buildCircle(
            context,
            size - strokeWidth * 3,
            innerProgress,
            innerColor,
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildTarget(context, targetValue),
              _buildValueEntry(context, '$outerValue', outerIcon, outerColor),
              _buildValueEntry(context, '$innerValue', innerIcon, innerColor),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCircle(
    BuildContext context,
    double circleSize,
    double progress,
    Color color,
  ) {
    return SizedBox(
      height: circleSize,
      width: circleSize,
      child: CircularProgressIndicator(
        value: progress,
        valueColor: AlwaysStoppedAnimation(color),
        backgroundColor: backgroundColor,
        strokeCap: strokeCap,
        strokeWidth: strokeWidth,
      ),
    );
  }

  Widget _buildTarget(BuildContext context, String target) {
    return Text(
      targetValue,
      style: Theme.of(
        context,
      ).primaryTextTheme.headlineLarge?.copyWith(color: textColor),
    );
  }

  Widget _buildValueEntry(
    BuildContext context,
    String entry,
    IconData icon,
    Color color,
  ) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          entry,
          style: Theme.of(
            context,
          ).primaryTextTheme.bodyLarge?.copyWith(color: textColor),
        ),
        Icon(icon, color: color),
      ].seperatedWith(SizedBox(width: 8)),
    );
  }
}
