import 'package:flutter/material.dart';

extension WidgetListWrapping on List<Widget> {
  List<Widget> wrapWith(Widget Function(Widget) wrapper) {
    if (isEmpty) {
      return [];
    }

    return [for (Widget widget in this) wrapper(widget)];
  }
}
