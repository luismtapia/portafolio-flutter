import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:portafolio/configuracion/utils.dart';
import 'package:portafolio/pruebas/my_painter.dart';
import 'package:portafolio/widgets/blurred_app_bar.dart';
import 'package:portafolio/widgets/drawer_menu.dart';
import 'package:portafolio/widgets/responsive_layout.dart';
import 'package:url_launcher/url_launcher.dart';
import '../configuracion/layout_config.dart';

class ContactView extends StatelessWidget {

  const ContactView({super.key});

  // metodos
  Future<void> hacerLlamada(String numeroTelefono) async {
    // const url = 'tel:+524612323069';
    final Uri  launchUri= Uri(scheme: 'tel', path: numeroTelefono);
    await launchUrl(launchUri);
  }

  Future<void> enviarCorreo(String correo) async {
    final Uri launchUri = Uri(
        scheme: 'mailto',
        path: correo,
        queryParameters: {'subject': 'Asunto del correo', 'body': 'Cuerpo del correo'}
    );

    await launchUrl(launchUri);
  }

  Future<void> enviarWhatsapp(String numeroTelefono, String mensaje) async {
    final String numeroFormateado = numeroTelefono.replaceAll(RegExp(r'\D'), '');
    final String urlMensaje = Uri.encodeComponent(mensaje);

    final Uri uri = Uri.parse('https://api.whatsapp.com/send/?phone=$numeroFormateado&text=$urlMensaje');
    await launchUrl(uri);
  }


  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: BlurredAppBar(isMobile: isMobile, title: isMobile ? "Contacto": 'Contactame te puedo ayudar a resolver tus dudas'),
      drawer: isMobile ? DrawerMenu() : null,
      body: ResponsiveLayout(
        mobile: _buildContactContent(context, mobileConfig),
        tablet: _buildContactContent(context, tabletConfig),
        desktop: _buildContactContent(context, desktopConfig),
      ),
    );
  }

  Widget _buildContactContent(context, LayoutConfig config){
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFFFFFFF),
            Color(0xFFF3E5F5), // Color muy claro de lavanda
          ],
        ),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Align(
              alignment: Alignment.topRight,
              child: CustomPaint(
                painter: MyPainter(),
                size: Size(200, 200),
              ),
            ),
            const SizedBox(height: 40.0),
            _buildCollaborationSection(config),
            const SizedBox(height: 40.0),
            _buildContactCard(config),
            const SizedBox(height: 40.0),
            _buildContactForm(),
            const SizedBox(height: 40.0),
            _buildFooter(context, config),
          ],
        ),
      ),
    );
  }

  Widget _buildContactCard(LayoutConfig config) {
    return Container(
      padding: const EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.8),
        borderRadius: BorderRadius.circular(20.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Text(
            '¿Hablemos?',
            style: TextStyle(
              fontSize: config.fontSizeBody,
              fontWeight: FontWeight.bold,
              color: Color(0xFF424242),
            ),
          ),
          const SizedBox(height: 20.0),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.email_outlined, color: Colors.black54),
            title: const Text(
              'luis.tapia.1190@gmail.com',
              style: TextStyle(
                fontSize: 16.0,
                color: Colors.black87,
                // decoration: TextDecoration.underline,
              ),
            ),
            onTap: () {
              enviarCorreo('luis.tapia.11.90@gmail.com');
            },
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const FaIcon(FontAwesomeIcons.phone, color: Colors.black54),
            title: const Text(
              '461 232 3069',
              style: TextStyle(
                fontSize: 16.0,
                color: Colors.black87,
                // decoration: TextDecoration.underline,
              ),
            ),
            onTap: () {
              hacerLlamada('+524612323069');
            },
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const FaIcon(FontAwesomeIcons.whatsapp, color: Colors.black54),
            title: const Text('WhatsApp',
              style: TextStyle(
                fontSize: 16.0,
                color: Colors.black87,
                // decoration: TextDecoration.underline,
              ),
            ),
            onTap: () {
              enviarWhatsapp('+524612323069', 'Hola, quiero contactarte');
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCollaborationSection(LayoutConfig config) {
    return Column(
      children: <Widget>[
        const Text(
          '¡Trabajemos Juntos!',
          style: TextStyle(
            fontSize: 22.0,
            fontWeight: FontWeight.w600,
            color: Color(0xFF424242),
          ),
        ),
        const SizedBox(height: 10.0),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Icon(Icons.lightbulb_outline, size: 30, color: Color(0xFF6A1B9A)),
            const SizedBox(width: 15.0),
            Expanded(
              child: Text(
                'También puedes escribirme para colaboraciones, propuestas freelance o cualquier otra cosa de tecnología.',
                style: TextStyle(
                  fontSize: config.fontSizeBody,
                  color: Colors.black54,
                  height: 1.5,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildContactForm() {
    return Container(
      padding: const EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.8),
        borderRadius: BorderRadius.circular(20.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: <Widget>[
          _buildTextField('Nombre'),
          const SizedBox(height: 20.0),
          _buildTextField('Correo Electrónico'),
          const SizedBox(height: 20.0),
          _buildTextField('Mensaje', maxLines: 5),
          const SizedBox(height: 20.0),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF81C784), // Un verde suave
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15.0),
              ),
              padding: const EdgeInsets.symmetric(vertical: 16.0),
              elevation: 5,
            ),
            child: const Center(
              child: Text(
                'Enviar Mensaje',
                style: TextStyle(
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(String hintText, {int maxLines = 1}) {
    return TextField(
      maxLines: maxLines,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(color: Colors.black54),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 15.0),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0),
          borderSide: const BorderSide(color: Colors.black12, width: 1.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0),
          borderSide: const BorderSide(color: Color(0xFF81C784), width: 2.0),
        ),
      ),
    );
  }

  Widget _buildFooter(BuildContext context, LayoutConfig config) {
    return Column(
      children: <Widget>[
        const Divider(height: 20, color: Colors.black26),
        const SizedBox(height: 10),
        Text(
          'El codigo bien escrito no solo funciona, tambien cuenta una historia',
          style: TextStyle(
            fontSize: config.fontSizeTitleConsole,
            color: Colors.black54,
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          '© 2025-presente | Luis Manuel Tapia Bautista',
          style: TextStyle(
            fontSize: 12.0,
            color: Colors.black54,
          ),
        ),
        const Text(
          'Todos los derechos reservados.',
          style: TextStyle(
            fontSize: 12.0,
            color: Colors.black54,
          ),
        ),
        const SizedBox(height: 40),
        const Text(
          'Política de Privacidad',
          style: TextStyle(
            fontSize: 12.0,
            color: Colors.black54,
          ),
        ),
        const SizedBox(height: 30),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const SizedBox(width: 20),
            _buildSocialIcon(context, FontAwesomeIcons.linkedin, "https://linkedin.com/in/luis-manuel-tapia-bautista-0b318b216", "Linkedin"),
            const SizedBox(width: 20),
            _buildSocialIcon(context, FontAwesomeIcons.github, "https://github.com/luismtapia", "GitHub"),
            const SizedBox(width: 20),
            _buildSocialIcon(context, FontAwesomeIcons.facebook, "https://facebook.com/luismtapia", "Facebook"),
            const SizedBox(width: 20),
            _buildSocialIcon(context, FontAwesomeIcons.youtube, "https://youtube.com/@luismanueltapiabautista361", "YouTube"),
            const SizedBox(width: 20),


          ],
        ),
      ],
    );
  }

  Widget _buildSocialIcon(BuildContext context, IconData icon, String url, String tooltip) {
    return IconButton(
      icon: FaIcon(icon),
      iconSize: 20,
      onPressed: () => abrirUrl(context, url),
      tooltip: tooltip,
    );
  }
}