import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Haptic {
  static void selection(BuildContext context) {
    HapticFeedback.selectionClick();
    Feedback.forTap(context);
  }

  static void light(BuildContext context) {
    HapticFeedback.lightImpact();
    Feedback.forTap(context);
  }

  static void medium(BuildContext context) {
    HapticFeedback.mediumImpact();
    Feedback.forTap(context);
  }

  static void heavy(BuildContext context) {
    HapticFeedback.heavyImpact();
    Feedback.forTap(context);
  }
}
