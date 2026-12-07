import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class NavigationVisibilityNotifier extends Notifier<bool> {
  @override
  bool build() {
    return true;
  }

  // when scrolling , the header section and bottom nav bar to minimise
  void handleScroll(ScrollController scroller) {
    if (!scroller.hasClients) return;

    final direction = scroller.position.userScrollDirection;

    if (direction == ScrollDirection.reverse) {
      state = false;
    }
    else if (direction == ScrollDirection.forward) {
      state = true;
    }
  }
}
