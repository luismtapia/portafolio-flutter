import 'package:flutter/material.dart';

import 'package:portafolio/pruebas/my_painter.dart';
import 'package:portafolio/widgets/blurred_app_bar.dart';
import 'package:portafolio/widgets/drawer_menu.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/project_card.dart';
import '../data/projects_data.dart';

class ProjectsView extends StatelessWidget {
  const ProjectsView({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: BlurredAppBar(isMobile: isMobile, title: 'Portafolio de proyectos'),
      drawer: isMobile ? DrawerMenu() : null,
      body: Stack(
        children: [
          // Fondo con degradado
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF0B169C), Color(0xFF9ED8F4)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          // Patrón visual con CustomPainter
          CustomPaint(
            painter: PatternPainter(),
            size: Size.infinite,
          ),
          CustomPaint(
            painter: MyPainter(),
            size: Size(200, 200),
          ),
          Align(
            alignment: Alignment.bottomRight,
            child: CustomPaint(
              painter: MyPainter(),
              size: Size(200, 200),
            ),
          ),

          // Contenido principal
          ResponsiveLayout(
            mobile: _buildProjectList(crossAxisCount: 1),
            tablet: _buildProjectList(crossAxisCount: 2),
            desktop: _buildProjectList(crossAxisCount: 2),
          ),
        ],
      ),
    );
  }

  Widget _buildProjectList({required int crossAxisCount}) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: GridView.count(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1.8,
        children: projects.map((project) => ProjectCard(project: project)).toList(),
      ),
    );
  }
}

class PatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.05) // Muy sutil para no opacar el contenido
      ..strokeWidth = 1;

    const spacing = 40.0;

    for (double x = 0; x < size.width; x += spacing) {
      for (double y = 0; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), 2, paint); // Patrón de puntos
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}