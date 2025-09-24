import 'package:flutter/material.dart';

class Responsive {
  static bool isMobile(double width) => width < 600;
  static bool isTablet(double width) => width >= 600 && width < 1100;
  static bool isDesktop(double width) => width >= 1100;
}

class ResponsiveLayout extends StatelessWidget {
  final Widget mobile;
  final Widget tablet;
  final Widget desktop;

  const ResponsiveLayout({
    required this.mobile,
    required this.tablet,
    required this.desktop,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (_, constraints) {
        final width = constraints.maxWidth;

        if (Responsive.isMobile(width)) return mobile;
        if (Responsive.isTablet(width)) return tablet;
        return desktop;
      },
    );
  }
}