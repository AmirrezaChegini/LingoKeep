import 'package:flutter/material.dart';

class MyColors {
  static const MyColors _i = MyColors._internal();
  const MyColors._internal();
  factory MyColors() => _i;

  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color transparent = Colors.transparent;
  static const Color primaryColor = Color(0xFF1E4C97);
  static const Color primarySecondary = Color(0xFFCFDFF7);
  static const Color searchBoxBG = Color(0xFF3F63A0);
  static const Color searchBoxColor = Color(0xFFECEFF1);
  static const Color backgroundApp = Color(0xFFE6EEF9);
  static const Color backgroundCard = Color(0xFFF1F6FC);
  static const Color textMain = Color(0xFF18181A);
  static const Color textMuted = Color(0xFF64748B);
  static const Color quizSuccess = Color(0xFF10B981);
  static const Color quizError = Color(0xFFEF4444);
  static const Color quizErrorBG = Color(0xFFFECACA);
  static const Color progressBG = Color(0xFFD0D8E3);
  static const Color answerColor = Color(0xFFCDD5E0);

  /// ----- Gradient -----
  static const LinearGradient headerGradient = LinearGradient(
    colors: [Color(0xFF3B5DAF),Color(0xFF7FCDE8)],
    begin: .centerStart,
    end: .centerEnd,
  );

  static const LinearGradient buttonGradient = LinearGradient(
    colors: [Color(0xFF205199),Color(0xFF4076C4)],
    begin: .centerStart,
    end: .centerEnd,
  );

  /// ----- Shadow -----
  static final BoxShadow softCardShadow = BoxShadow(
    color: MyColors.black.withValues(alpha: 0.2),
    blurRadius: 14,
    offset: const Offset(0, 4),
  );

  static final BoxShadow floatingCardShadow = BoxShadow(
    color: const Color(0xFF1A365D).withValues(alpha: 0.5),
    blurRadius: 24,
    offset: const Offset(0, 12),
  );

  static final BoxShadow buttonGlowShadow = BoxShadow(
    color: const Color(0xFF3B82F6).withValues(alpha: 0.4),
    blurRadius: 16,
    offset: const Offset(0, 6),
  );
}
