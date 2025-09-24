import 'package:flutter/material.dart';

class TerminalScreen extends StatefulWidget {
  @override
  _TerminalScreenState createState() => _TerminalScreenState();
}

class _TerminalScreenState extends State<TerminalScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<String> _output = [];

  void _handleCommand(String command) {
    setState(() {
      _output.add("> $command");
      // Simulación de respuesta
      if (command == "help") {
        _output.add("Comandos disponibles: help, clear, echo [texto]");
      } else if (command.startsWith("echo ")) {
        _output.add(command.substring(5));
      } else if (command == "clear") {
        _output.clear();
      } else {
        _output.add("Comando desconocido.");
      }
      _controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        children: [
          Expanded(
            child: ListView(
              children: _output
                  .map((line) => Text(
                line,
                style: TextStyle(color: Colors.greenAccent),
              ))
                  .toList(),
            ),
          ),
          TextField(
            controller: _controller,
            style: TextStyle(color: Colors.white),
            cursorColor: Colors.greenAccent,
            decoration: InputDecoration(
              hintText: 'Escribe un comando...',
              hintStyle: TextStyle(color: Colors.grey),
              border: InputBorder.none,
            ),
            onSubmitted: _handleCommand,
          ),
        ],
      ),
    );
  }
}