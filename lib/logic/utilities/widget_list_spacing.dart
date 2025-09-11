import 'package:flutter/material.dart';

extension WidgetListSpacing on List<Widget> {
  List<Widget> seperatedWith(Widget separator) {
    if (isEmpty) return [];

    return [
      for (int i = 0; i < length; i++) ...[
        this[i],
        if (i < length - 1) separator,
      ],
    ];
  }
}
