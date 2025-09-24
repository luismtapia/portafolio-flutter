import 'package:flutter/material.dart';
import 'package:portafolio/configuracion/layout_config.dart';
import 'package:portafolio/pruebas/my_painter.dart';
import 'package:portafolio/widgets/blurred_app_bar.dart';
import 'package:portafolio/widgets/console_card.dart';
import 'package:portafolio/widgets/responsive_layout.dart';
import '../widgets/drawer_menu.dart';
import '../widgets/nav_bar.dart';

class AboutView extends StatelessWidget {
  const AboutView({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: BlurredAppBar(isMobile: isMobile, title: 'Acerca de mi'),
      drawer: isMobile ? DrawerMenu() : null,

      body: ResponsiveLayout(
        mobile: _buildContent(context, mobileConfig),
        tablet: _buildContent(context, tabletConfig),
        desktop: _buildContent(context, desktopConfig),
      ),
    );
  }


  Widget _buildContent(BuildContext context, LayoutConfig config) {
    return Center(
      child: SizedBox(
        width: 800,
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Align(
                alignment: Alignment.topRight,
                child: CustomPaint(
                  painter: MyPainter(),
                  size: Size(200, 200),
                ),
              ),
              Text('Luis Tapia', style: TextStyle(fontSize: config.fontSizeTitle, fontWeight: FontWeight.bold)),
              SizedBox(height: config.spacing),
              Text(
                'Apasionado por el desarrollo de aplicaciones móviles y web. Creo experiencias que transmiten confianza y claridad.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: config.fontSizeBody),
              ),
              SizedBox(height: 16),
              ConsoleSimulation(config),
              // buildConsole(context, config),
            ],
          )
        ),
      ),
    );
  }
}














class TypewriterText extends StatefulWidget {
  final String text;
  final TextStyle style;
  final Duration speed;
  final VoidCallback? onFinished;

  const TypewriterText({
    super.key,
    required this.text,
    required this.style,
    required this.speed,
    this.onFinished,
  });

  @override
  State<TypewriterText> createState() => _TypewriterTextState();
}

class _TypewriterTextState extends State<TypewriterText> {
  String _visibleText = '';
  int _index = 0;

  @override
  void initState() {
    super.initState();
    _startTyping();
  }

  void _startTyping() {
    Future.doWhile(() async {
      await Future.delayed(widget.speed);
      if (_index < widget.text.length) {
        setState(() {
          _visibleText += widget.text[_index];
          _index++;
        });
        return true;
      } else {
        widget.onFinished?.call();
        return false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Text(_visibleText, style: widget.style);
  }
}




class ConsoleSimulation extends StatefulWidget {
  final LayoutConfig config;
  const ConsoleSimulation(this.config, {super.key});

  @override
  State<ConsoleSimulation> createState() => _ConsoleSimulationState();
}

class _ConsoleSimulationState extends State<ConsoleSimulation> {
  int currentIndex = 0;
  TextEditingController comandoController = TextEditingController();
  String comando = '';

  static const String prompt = '[root@localhost:~#] ';
  static const String simulatedOutput = '''
H/W path       Device           Class             Description
===============================================================
/0/0           mindset          philosophy        Modularidad emocional y escalabilidad visual
/0/1           appxion          system            Fundador, desarrollador principal, visión estratégica
/0/2           dart/flutter     language          Dominio avanzado multiplataforma
/0/4           github-actions   automation        Integración de logros y flujos inteligentes
''';

  late List<_ConsoleEntry> entries;

  void evaluarComando(String comando) {
    switch (comando.trim().toLowerCase()) {
      case 'cls':
        setState(() {
          currentIndex = 0;
          entries.clear();
          // Agrega una entrada vacía para que el prompt reaparezca
          entries.add(_ConsoleEntry(
            prefix: prompt,
            text: 'dfghdf', // sin texto, solo el prompt
            speed: const Duration(milliseconds: 0),
            style: const TextStyle(color: Colors.greenAccent, fontFamily: 'monospace'),
          ));

        });
        break;

      case 'help':
        setState(() {
          entries =[
              _ConsoleEntry(
                prefix: '''
  Comandos disponibles:
  - cls: Limpia la consola
  - help: Muestra esta ayuda
  - info: Muestra información del sistema
  - historia: Muestra un evento histórico aleatorio
  - qr: Genera un código QR con el texto actual
  - exit: Cierra la sesión o componente
  ''',
                text: "...",
                speed: const Duration(milliseconds: 300),
                style: const TextStyle(color: Colors.white, fontFamily: 'monospace')
              )
          ];
        });
        break;

        case 'exit':
        setState(() {
          // output = '👋 Cerrando sesión...';
          // currentIndex = 0;
          // entries = List.from(initialEntries);
          // entries = [
          //   _ConsoleEntry(
          //   prefix: prompt,
          //   text: 'lshw -short',
          //   speed: const Duration(milliseconds: 300),
          //   style: const TextStyle(color: Colors.greenAccent, fontFamily: 'monospace'),
          //   )
          // ];
        });
        break;

      default:
        setState(() {
          entries.add(
              _ConsoleEntry(
                prefix: '❌ Comando no reconocido: "$comando"\nEscribe "help" para ver opciones.',
                text: "...",
                speed: const Duration(milliseconds: 300),
                style: const TextStyle(color: Colors.white, fontFamily: 'monospace')
              )
          );
        });

    }
    comandoController.clear();
  }

  @override
  void initState() {
    super.initState();
    entries = [
      _ConsoleEntry(
        prefix: prompt,
        text: 'lshw -short',
        speed: const Duration(milliseconds: 300),
        style: const TextStyle(color: Colors.greenAccent, fontFamily: 'monospace'),
      ),
      _ConsoleEntry(
        text: simulatedOutput,
        speed: const Duration(microseconds: 1),
        style: const TextStyle(color: Colors.white, fontFamily: 'monospace'),
      ),
      _ConsoleEntry(
        text: '...',
        speed: const Duration(milliseconds: 300),
        style: const TextStyle(color: Colors.white, fontFamily: 'monospace'),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {

    return Card(
        color: const Color(0xFF0D1117),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 4,
        child: Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              height: 400,
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Encabezado tipo barra de ventana
                    Row(
                      children: [
                        CircleAvatar(radius: 6, backgroundColor: Colors.red),
                        SizedBox(width: 6),
                        CircleAvatar(radius: 6, backgroundColor: Colors.yellow),
                        SizedBox(width: 6),
                        CircleAvatar(radius: 6, backgroundColor: Colors.green),
                        //Spacer(),
                        widget.config == mobileConfig ?
                        Text('    Luis Tapia — root@localhost: ~',
                          style: TextStyle(color: Colors.white70, fontSize: widget.config.fontSizeTitleConsole),
                        )
                            :
                        Text('    Luis Manuel Tapia Bautista — root@localhost: ~',
                          style: TextStyle(color: Colors.white70, fontSize: widget.config.fontSizeTitleConsole),
                        ),
                        Spacer(),
                        IconButton(
                          onPressed: () {
                            showModalBottomSheet(
                              context: context,
                              backgroundColor: Colors.grey[900],
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                              ),
                              builder: (BuildContext context) {
                                return Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '¿Necesitas ayuda?',
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                      SizedBox(height: 12),
                                      Text(
                                        'Aquí puedes encontrar información sobre cómo usar esta sección, consejos visuales o enlaces útiles.',
                                        style: TextStyle(color: Colors.white70),
                                      ),
                                      SizedBox(height: 16),
                                      ElevatedButton.icon(
                                        onPressed: () {
                                          // Acción adicional, como abrir documentación
                                          Navigator.pop(context);
                                        },
                                        icon: Icon(Icons.open_in_new),
                                        label: Text('Ver documentación'),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.blueAccent,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            );
                          },
                          icon: Icon(Icons.help, size: 18, color: Colors.white70),
                        )
                      ],
                    ),
                    const SizedBox(height: 16),
                    Expanded(
                      child: ListView(
                          physics: const NeverScrollableScrollPhysics(),
                          children: entries.asMap().entries.map((entry) {
                            final i = entry.key;
                            final _ConsoleEntry e = entry.value;

                            if (i > currentIndex) return const SizedBox.shrink();

                            return Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  e.prefix ?? '', // aparece de golpe
                                  style: e.style,
                                ),
                                Expanded(
                                  child: TypewriterText(
                                    text: e.text,
                                    style: e.style,
                                    speed: const Duration(milliseconds: 30),
                                    onFinished: () {
                                      if (i == currentIndex && currentIndex < entries.length - 1) {
                                        setState(() {
                                          currentIndex++;
                                        });
                                      }
                                    },
                                  ),
                                ),
                              ],
                            );
                          }).toList(),
                      )
                    ),
                    if (currentIndex == entries.length - 1)
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(prompt,
                            style: TextStyle(color: Colors.greenAccent, fontFamily: 'monospace'),
                          ),
                          Expanded(
                            child: TextField(
                              style: const TextStyle(
                                color: Colors.greenAccent,
                                fontFamily: 'monospace',
                                fontSize: 16,
                              ),
                              cursorColor: Colors.greenAccent,
                              decoration: const InputDecoration(
                                isDense: true,
                                contentPadding: EdgeInsets.zero,
                                border: InputBorder.none,
                                hintStyle: TextStyle(color: Colors.greenAccent),
                              ),
                              keyboardType: TextInputType.text,
                              autofocus: true,
                              controller: comandoController,
                              onChanged: (value) {
                                setState(() {
                                  comando = value;
                                });
                              },
                              onSubmitted: (value) {
                                evaluarComando(value);
                              },

                            ),
                          ),
                        ],
                      ),
                  ]
              ),
            ),
        )
    );
  }
}



class _ConsoleEntry {
  final String text;
  final TextStyle style;
  final String? prefix;
  final Duration? speed;

  _ConsoleEntry({required this.text, required this.style, this.prefix, this.speed});
}

