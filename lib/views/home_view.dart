import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:portafolio/data/categorias_data.dart';
import 'package:portafolio/pruebas/my_painter.dart';
import 'package:portafolio/widgets/blurred_app_bar.dart';
import '../configuracion/layout_config.dart';
import '../data/projects_data.dart';
import '../widgets/drawer_menu.dart';
import '../widgets/responsive_layout.dart';



class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    return Scaffold(
      backgroundColor: Colors.white,
      extendBodyBehindAppBar: true,
      appBar: BlurredAppBar(isMobile: isMobile, title: 'Categorias de proyectos'),
      drawer: isMobile ? DrawerMenu() : null,

      body: SingleChildScrollView(
        child: Column(
          children: [
            // ResponsiveLayout(
            //   mobile: _buildMobileContent(),
            //   tablet: _buildDesktopContent(),
            //   desktop: _buildDesktopContent(),
            // ),
            // const AppFooter(),
            // SplitCardClean(),
            // SkillCard(
            //   skill: 'Java',
            //   description: 'Proyectos desarrollados en Java...',
            //   progress: 0.85,
            // ),
            // Container(
            //   margin: const EdgeInsets.symmetric(vertical: 12),
            //   decoration: BoxDecoration(
            //     color: Colors.white,
            //     borderRadius: BorderRadius.circular(16),
            //   ),
            //   child: Row(
            //       children: [
            //         Column(
            //             mainAxisAlignment: MainAxisAlignment.center,
            //             children: [
            //               Text('Java', style: TextStyle(fontSize: 20)),
            //               Text('05', style: TextStyle(fontSize: 45)),
            //             ]
            //         ),
            //         Container(
            //           width: 10,
            //           height: 100,
            //           color: Colors.black,
            //         ),
            //         Text('Desarrollador modular enfocado en soluciones clínicas y empresariales.', style: TextStyle(fontSize: 24)),
            //         Spacer(),
            //         Container(
            //           width: 80,
            //           height: 80,
            //           decoration: BoxDecoration(
            //             color: Colors.black,
            //             borderRadius: BorderRadius.circular(160),
            //           )
            //         ),
            //         Container(
            //           width: 100,
            //           height: 100,
            //           decoration: BoxDecoration(
            //             color: Colors.black,
            //             borderRadius: BorderRadius.only(
            //               topRight: Radius.circular(16),
            //               bottomRight: Radius.circular(16),
            //             ),
            //           )
            //         ),
            //
            //       ]
            //   ),
            //
            // ),
            ResponsiveLayout(
              mobile: _buildCategoriaList(1, mobileConfig),
              tablet: _buildCategoriaList(2, tabletConfig),
              desktop: _buildCategoriaList(3, desktopConfig),
            ),
          ],
        ),
      )
    );
  }

  Widget _buildCategoriaList(int crossAxisCount, LayoutConfig config) {
    final int cantidadCategoriasJava = projects.where((project) => project.categoria == 'java').length;
    final int cantidadCategoriasJavaScript = projects.where((project) => project.categoria == 'javascript').length;
    final int cantidadCategoriasFlutter = projects.where((project) => project.categoria == 'flutter').length;
    final int cantidadCategoriasHtml = projects.where((project) => project.categoria == 'html').length;
    final int cantidadCategoriasReact = projects.where((project) => project.categoria == 'react').length;
    final int cantidadCategoriasPHP = projects.where((project) => project.categoria == 'php').length;


    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Align(
            alignment: Alignment.topRight,
            child: CustomPaint(
              painter: MyPainter(),
              size: Size(200, 200),
            ),
          ),
          SizedBox(height: 50),
          Center(
              child: Column(
                  children: [
                    Text("Portafolio de proyectos", style: TextStyle(fontSize: config.fontSizeTitleLarge)),
                    SizedBox(height: 50),
                    Text("Resumen de las tecnologías utilizadas", style: TextStyle(fontSize: config.fontSizeTitle)),
                  ]
              )
          ),
          SizedBox(height: 50),
          GridView.count(
            crossAxisCount: crossAxisCount,
            shrinkWrap: true,
            childAspectRatio: 1.6,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            physics: const NeverScrollableScrollPhysics(),
            children: categorias.map((categoria) {
              final int cantidad = projects.where((project) => project.categoria.toLowerCase() == categoria.nombre.toLowerCase()).length;

              return Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: categoria.gradientColors,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Stack(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              IconButton(
                                  onPressed: (){
                                    print('Boton presionado');
                                  },
                                  icon: Icon(categoria.icon, color: Colors.white, size: 32)
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  categoria.nombre,
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            categoria.descripcion,
                            style: const TextStyle(
                              fontSize: 16,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Positioned(
                      bottom: 12,
                      right: 16,
                      child: Text(
                        '$cantidad',
                        style: const TextStyle(
                          fontSize: 72,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          shadows: [
                            Shadow(
                              blurRadius: 6,
                              color: Colors.black45,
                              offset: Offset(2, 2),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ]
      ),
    );
  }

}




class SplitCardClean extends StatelessWidget {
  const SplitCardClean({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.3,
      child: Row(
        children: [
          // Container izquierdo (1/3)
          Expanded(
            flex: 2,
            child: Stack(
              children: [
                Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(24),
                      bottomLeft: Radius.circular(24),
                    ),
                  ),
                  // padding: const EdgeInsets.only(left: 56, right: 16, top: 16, bottom: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Java', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      const Text('Proyectos desarrollados en Java...'),
                      const Spacer(),
                      const LinearProgressIndicator(value: 0.75),
                      CustomPaint(
                        size: Size(100, 100),
                        painter: LineasPainter(),
                      ),
                    ],
                  ),
                ),
                // Avatar centrado en borde derecho
                Align(
                  alignment: Alignment.centerRight,
                  child: Transform.translate(
                    offset: const Offset(50, 0),
                    child: const CircleAvatar(
                      radius: 60,
                      backgroundColor: Colors.green,
                      child: Icon(Icons.person, size: 40),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Container derecho (1/3)
          Expanded(
            flex: 1,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


class LineasPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;

    final path = Path();

    path.moveTo(0, 10);
    path.lineTo(50, 10);

    path.moveTo(0, 20);
    path.lineTo(100, 20);

    path.moveTo(0, 30);
    path.lineTo(50, 30);


    // // path.lineTo(size.width, 10);
    // path.lineTo(size.width, size.height * 2);
    // path.close();

    canvas.drawPath(path, paint);

  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class SkillCard extends StatelessWidget {
  final String skill;
  final String description;
  final double progress;

  const SkillCard({
    required this.skill,
    required this.description,
    required this.progress,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            // Texto a la izquierda
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(skill, style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 8),
                  Text(description, style: Theme.of(context).textTheme.bodyMedium),
                  const SizedBox(height: 16),
                  LinearProgressIndicator(value: progress),
                ],
              ),
            ),
            // Avatar a la derecha
            const CircleAvatar(
              radius: 32,
              child: Icon(Icons.person, size: 32),
            ),
          ],
        ),
      ),
    );
  }
}


class OptionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<Color> gradientColors;
  final String description;
  final int cantidad;

  const OptionCard({
    required this.title,
    required this.icon,
    required this.gradientColors,
    required this.description,
    required this.cantidad,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gradientColors,
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 36, color: Colors.white),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.white70,
            ),
          ),
          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              '$cantidad',
              style: const TextStyle(
                fontSize: 72,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                shadows: [
                  Shadow(
                    blurRadius: 4,
                    color: Colors.black26,
                    offset: Offset(2, 2),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

