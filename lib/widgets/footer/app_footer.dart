// widgets/app_footer.dart
import 'package:flutter/material.dart';
import 'package:portafolio/widgets/footer/footer_wave.dart';
import 'package:portafolio/widgets/footer/social_icons.dart';
import 'package:portafolio/widgets/responsive_layout.dart';

class AppFooter extends StatelessWidget {
  const AppFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
        mobile: mobile(),
        tablet: tablet(),
        desktop: desktop(context)
    );
    //   Container(
    //   child: Column(
    //     crossAxisAlignment: CrossAxisAlignment.center,
    //     children: [
    //       const Text(
    //         '© 2025 Appxion | Modularidad con propósito',
    //         style: TextStyle(fontSize: 14, color: Colors.black54),
    //       ),
    //       const SizedBox(height: 8),
    //       const SocialIcons(),
    //       const SizedBox(height: 8),
    //     ],
    //   ),
    // );
  }

  Widget mobile() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: const [
          Text(
            '© 2025 Appxion | Modularidad con propósito',
            style: TextStyle(fontSize: 12, color: Colors.black54),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 8),
          SocialIcons(layout: 'mobile',),
          SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget tablet(){
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: const [
          Text(
            '© 2025 Appxion | Modularidad con propósito',
            style: TextStyle(fontSize: 14, color: Colors.black54),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 8),
          SocialIcons(layout: 'tablet',),
          SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget desktop(BuildContext context){
    return Column(
        crossAxisAlignment: CrossAxisAlignment.center,

        children: [

          const Text(
            '© 2025 Appxion | Modularidad con propósito',
            style: TextStyle(fontSize: 14, color: Colors.black54),
          ),
          const SocialIcons(layout: 'desktop',),
          const SizedBox(height: 8),
          // Row(
          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //   children: [
          //     Padding(
          //       padding: const EdgeInsets.all(16.0),
          //       child:CustomPaint(
          //         size: Size(MediaQuery.of(context).size.width-100, 200),
          //         painter: FooterWavePainter(),
          //       ),
          //     )
          //   ],
          // ),
          // CustomPaint(
          //   size: Size(400, 400), // Tamaño del canvas
          //   painter: CenterCirclePainter(),
          // ),
          CustomPaint(
            size: Size(MediaQuery.of(context).size.width-100, 200),
            painter: CubicPainter(),
          ),
          // Container(
          //   width: MediaQuery.of(context).size.width,
          //   height: 200,
          //   decoration: BoxDecoration(
          //     color: Colors.black,
          //     borderRadius: BorderRadius.circular(8),
          //   ),
          //
          // )
        ]
    );
  }



}


class CubicPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.fill;

    final path = Path();

    // path.moveTo(10, 150);
    //
    // path.cubicTo(
    //   100, 50, // control point 1
    //   200, 250, // control point 2
    //   300, 150, // end point
    // );

    path.moveTo(0, size.height * 0.8);

// Primera curva: hacia abajo
    path.cubicTo(
      size.width * 0.05, size.height * 0.8, // control 1
      size.width * 0.15, size.height * 0.8, // control 2
      size.width * 0.25, size.height * 0.5, // punto medio
    );

// Segunda curva: hacia arriba y termina en el centro
    path.cubicTo(
      size.width * 0.35, size.height * 0.2, // control 1
      size.width * 0.4, size.height * 0.2,  // control 2
      size.width * 0.5, size.height * 0.2,  // punto final (centro)
    );



    // Tercera curva: desde el centro hacia abajo
    path.cubicTo(
      size.width * 0.6, size.height * 0.2,  // control 1 (simétrico de 0.4)
      size.width * 0.65, size.height * 0.2, // control 2 (simétrico de 0.35)
      size.width * 0.75, size.height * 0.5, // punto final (simétrico de 0.25)
    );

// Cuarta curva: hacia abajo y termina en el borde derecho
    path.cubicTo(
      size.width * 0.85, size.height * 0.8, // control 1 (simétrico de 0.15)
      size.width * 0.95, size.height * 0.8, // control 2 (simétrico de 0.05)
      size.width, size.height * 0.8,        // punto final (simétrico de 0)
    );

    path.lineTo(size.width, size.height * 2);
    path.lineTo(0, size.height * 2);
    path.close();

    canvas.drawPath(path, paint);

    final circlePaint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.fill;

    final center = Offset(size.width / 2, size.height / 1);
    final radius = size.width/6;

    canvas.drawCircle(center, radius, circlePaint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

class CenterCirclePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.fill;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = 60.0; // Puedes ajustar este valor

    canvas.drawCircle(center, radius, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}