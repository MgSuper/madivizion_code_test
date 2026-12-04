import 'package:flutter/animation.dart';

class AppMotion {
  AppMotion._();

  static const Duration challengeEntrance = Duration(milliseconds: 850);

  static const Duration tabTransition = Duration(milliseconds: 300);

  static const Duration earnAttention = Duration(milliseconds: 650);

  static const Curve entranceCurve = Curves.easeOutCubic;
  static const Curve tabCurve = Curves.easeInOut;
}
