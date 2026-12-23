import 'package:flutter/material.dart';

class Motion {
  static const Duration quizDuration = Duration(seconds: 15);

  static Duration duration(
      BuildContext context, [
        int milliseconds = 300,
      ]) {
    if (MediaQuery.disableAnimationsOf(context)) {
      return Duration.zero;
    }

    return Duration(milliseconds: milliseconds);
  }

  static const Curve curve = Curves.easeInOut;
}