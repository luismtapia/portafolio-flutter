// widgets/social_icons_row.dart
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class SocialIcons extends StatelessWidget {
  const SocialIcons({super.key, required layout});

  final double iconSize = 28;

  void _launch(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 16,
      children: [
        IconButton(
          icon: const FaIcon(FontAwesomeIcons.github),
          iconSize: iconSize,
          onPressed: () => _launch('https://github.com/luismtapia'),
          tooltip: 'GitHub',
        ),
        IconButton(
          icon: const FaIcon(FontAwesomeIcons.linkedin),
          iconSize: iconSize,
          onPressed: () => _launch('https://linkedin.com/in/luismtapia'),
          tooltip: 'LinkedIn',
        ),
        IconButton(
          icon: const FaIcon(FontAwesomeIcons.twitter),
          iconSize: iconSize,
          onPressed: () => _launch('https://twitter.com/luismtapia'),
          tooltip: 'Twitter',
        ),
        IconButton(
          icon: const FaIcon(FontAwesomeIcons.envelope),
          iconSize: iconSize,
          onPressed: () => _launch('mailto:luismtapia@email.com'),
          tooltip: 'Email',
        ),
      ],
    );
  }
}