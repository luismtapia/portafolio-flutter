import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:portafolio/pruebas/my_painter.dart';

class DrawerMenu extends StatelessWidget {
  const DrawerMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.only(topRight: Radius.circular(16)),
      child: Drawer(
        child: Stack(
          children: [
            // 🎨 Fondo pintado con CustomPainter
            CustomPaint(
              painter: DrawerBackgroundPainter(),
              size: Size.infinite,
            ),
            CustomPaint(
              painter: MyPainter(),
              size: Size(200, 200),
            ),

            // 🌫️ Capa con blur sobre el fondo
            BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
              child: Container(
                color: Colors.white.withOpacity(0.1), // Ajusta opacidad según estilo
              ),
            ),

            // 📦 Contenido del Drawer
            Column(
              children: [
                DrawerHeader(
                  decoration: BoxDecoration(
                    color: Colors.transparent, // Para que se vea el fondo pintado
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 30,
                            backgroundColor: Colors.white,
                            child: Icon(Icons.person, size: 30, color: Colors.grey),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            'Luis Manuel Tapia',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              letterSpacing: 1.2,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 30),
                      const Text(
                        'Ingeniero en Sistemas Computacionales',
                        style: TextStyle(fontSize: 12, color: Colors.white70),
                      ),
                      const Text(
                        'Desarrollador de software',
                        style: TextStyle(fontSize: 12, color: Colors.white70),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView(
                    children: [
                      _buildMenuItem(context, Icons.home, 'Inicio', '/'),
                      _buildMenuItem(context, Icons.person, 'Sobre mí', '/about'),
                      _buildMenuItem(context, Icons.work, 'Proyectos', '/projects'),
                      _buildMenuItem(context, Icons.mail, 'Contacto', '/contact'),
                    ],
                  ),
                ),
                const Divider(color: Colors.white54),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    'Appxion © 2025',
                    style: TextStyle(color: Colors.white70, fontSize: 15),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem(BuildContext context, IconData icon, String label, String route) {
    return ListTile(
      leading: Icon(icon, color: Colors.white),
      title: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.8,
        ),
      ),
      hoverColor: Colors.white24,
      onTap: () {
        Navigator.pop(context);
        context.go(route);
      },
    );
  }
}

class DrawerBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = LinearGradient(
        colors: [Colors.pinkAccent, Colors.deepPurpleAccent],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint);

    // Puedes agregar formas, curvas, patrones aquí
    final circlePaint = Paint()..color = Colors.white.withOpacity(0.05);
    canvas.drawCircle(Offset(size.width * 0.8, size.height * 0.2), 80, circlePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}