import 'package:flutter/material.dart';

import 'session_timeout.dart';

class ActivityDetector extends StatelessWidget {
  final Widget child;

  const ActivityDetector({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Listener(
      behavior: HitTestBehavior.translucent,

      onPointerDown: (_) {
        SessionTimeout.resetTimer();
      },

      onPointerMove: (_) {
        SessionTimeout.resetTimer();
      },

      onPointerUp: (_) {
        SessionTimeout.resetTimer();
      },

      onPointerCancel: (_) {
        SessionTimeout.resetTimer();
      },

      child: child,
    );
  }
}
