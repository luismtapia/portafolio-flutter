import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:portafolio/widgets/nav_bar.dart';

class BlurredAppBar extends StatelessWidget implements PreferredSizeWidget {
  final bool isMobile;
  final String title;

  const BlurredAppBar({super.key, required this.isMobile, required this.title});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: AppBar(
          backgroundColor: Colors.white.withOpacity(0.3),
          elevation: 0,
          centerTitle: isMobile ? true : false,
          title: Text(title, style: TextStyle(fontWeight: FontWeight.w600)),
          actions: isMobile ? null : [const NavBar()],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}