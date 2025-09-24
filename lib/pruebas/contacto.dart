import 'package:flutter/material.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.black),
          onPressed: () {},
        ),
        title: const Text(
          'Contacto',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.5,
          ),
        ),
        centerTitle: true,
      ),
      body: Container(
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
              _buildContactCard(),
              const SizedBox(height: 40.0),
              _buildCollaborationSection(),
              const SizedBox(height: 40.0),
              _buildContactForm(),
              const SizedBox(height: 40.0),
              _buildFooter(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContactCard() {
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
          const Text(
            '¿Hablemos?',
            style: TextStyle(
              fontSize: 28.0,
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
                decoration: TextDecoration.underline,
              ),
            ),
            onTap: () {}, // Agrega la lógica para abrir el correo
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.phone_outlined, color: Colors.black54),
            title: const Text(
              '+52 461 232 3069',
              style: TextStyle(
                fontSize: 16.0,
                color: Colors.black87,
                decoration: TextDecoration.underline,
              ),
            ),
            onTap: () {}, // Agrega la lógica para hacer la llamada
          ),
        ],
      ),
    );
  }

  Widget _buildCollaborationSection() {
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
            const Expanded(
              child: Text(
                'También puedes escribirme para colaboraciones, propuestas freelance o cualquier otra cosa de tecnología.',
                style: TextStyle(
                  fontSize: 16.0,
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

  Widget _buildFooter() {
    return Column(
      children: <Widget>[
        const Divider(height: 20, color: Colors.black26),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            _buildSocialIcon(Icons.camera_alt_outlined), // Placeholder for Instagram
            const SizedBox(width: 20),
            _buildSocialIcon(Icons.linked_camera), // Placeholder for LinkedIn
            const SizedBox(width: 20),
            _buildSocialIcon(Icons.mail_outline), // Placeholder for Twitter
          ],
        ),
        const SizedBox(height: 10),
        const Text(
          '© 2023 Todos los derechos reservados.',
          style: TextStyle(
            fontSize: 12.0,
            color: Colors.black54,
          ),
        ),
        const Text(
          'Política de Privacidad',
          style: TextStyle(
            fontSize: 12.0,
            color: Colors.black54,
            decoration: TextDecoration.underline,
          ),
        ),
      ],
    );
  }

  Widget _buildSocialIcon(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        color: Colors.black12,
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Icon(icon, color: Colors.black54, size: 20),
    );
  }
}