import 'package:flutter/material.dart';

class LayoutConfig {
  final double fontSizeTitleLarge;
  final double fontSizeTitle;
  final double fontSizeBody;
  final double fontSizeTitleConsole;
  final double spacing;
  final EdgeInsets padding;

  const LayoutConfig({
    required this.fontSizeTitleLarge,
    required this.fontSizeTitle,
    required this.fontSizeBody,
    required this.fontSizeTitleConsole,
    required this.spacing,
    required this.padding,
  });
}

final mobileConfig = LayoutConfig(
  fontSizeTitleLarge: 34,
  fontSizeTitle: 24,
  fontSizeBody: 14,
  fontSizeTitleConsole: 12,
  spacing: 12,
  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
);

final tabletConfig = LayoutConfig(
  fontSizeTitleLarge: 54,
  fontSizeTitle: 28,
  fontSizeBody: 16,
  fontSizeTitleConsole: 14,
  spacing: 16,
  padding: EdgeInsets.symmetric(horizontal: 32, vertical: 32),
);

final desktopConfig = LayoutConfig(
  fontSizeTitleLarge: 84,
  fontSizeTitle: 32,
  fontSizeBody: 18,
  fontSizeTitleConsole: 16,
  spacing: 20,
  padding: EdgeInsets.symmetric(horizontal: 64, vertical: 48),
);