import 'package:flutter/material.dart';
import 'colors.dart';

/// Swasthio Shadow + Glow tokens
abstract final class SwasthioShadows {
  SwasthioShadows._();

  static const List<BoxShadow> sm = [
    BoxShadow(
      color: Color(0x660000000),
      blurRadius: 8,
      offset: Offset(0, 2),
    ),
  ];

  static const List<BoxShadow> md = [
    BoxShadow(
      color: Color(0x80000000),
      blurRadius: 16,
      offset: Offset(0, 4),
    ),
  ];

  static const List<BoxShadow> lg = [
    BoxShadow(
      color: Color(0x99000000),
      blurRadius: 32,
      offset: Offset(0, 8),
    ),
  ];

  static const List<BoxShadow> glowAccent = [
    BoxShadow(
      color: SwasthioColors.glowAzure,
      blurRadius: 16,
      spreadRadius: 0,
    ),
  ];

  static const List<BoxShadow> glowVital = [
    BoxShadow(
      color: SwasthioColors.glowVital,
      blurRadius: 16,
      spreadRadius: 0,
    ),
  ];

  static const List<BoxShadow> glowAlert = [
    BoxShadow(
      color: SwasthioColors.glowAlert,
      blurRadius: 20,
      spreadRadius: 0,
    ),
  ];

  static const List<BoxShadow> glowAmber = [
    BoxShadow(
      color: SwasthioColors.glowAmber,
      blurRadius: 16,
      spreadRadius: 0,
    ),
  ];

  static const List<BoxShadow> cardElevated = [
    BoxShadow(
      color: Color(0x80000000),
      blurRadius: 16,
      offset: Offset(0, 4),
    ),
    BoxShadow(
      color: Color(0x0D4FC3F7),
      blurRadius: 1,
      offset: Offset(0, 1),
    ),
  ];
}
