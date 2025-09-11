import 'package:flutter/material.dart';

class SingleValueCircularIndicator extends StatelessWidget {
  final double value;
  final String valuePostfix;
  final String description;
  final double max;
  final Color color;
  final Color? textColor;
  final Color? backgroundColor;
  final double size;
  final StrokeCap strokeCap;
  final double strokeWidth;

  const SingleValueCircularIndicator({
    super.key,
    required this.value,
    this.valuePostfix = '',
    required this.description,
    required this.max,
    required this.color,
    this.textColor,
    this.backgroundColor,
    this.size = 120,
    this.strokeCap = StrokeCap.round,
    this.strokeWidth = 12,
  });

  @override
  Widget build(BuildContext context) {
    double progress = (value / max).clamp(0.0, 1.0);

    return Container(
      height: size,
      width: size,
      color: backgroundColor,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            height: size - strokeWidth,
            width: size - strokeWidth,
            child: CircularProgressIndicator(
              value: progress,
              valueColor: AlwaysStoppedAnimation(color),
              backgroundColor: backgroundColor,
              strokeCap: strokeCap,
              strokeWidth: strokeWidth,
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '$value$valuePostfix',
                style: Theme.of(
                  context,
                ).primaryTextTheme.headlineMedium?.copyWith(color: textColor),
              ),
              Text(
                description,
                style: Theme.of(
                  context,
                ).primaryTextTheme.titleMedium?.copyWith(color: textColor),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
