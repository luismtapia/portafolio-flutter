import 'package:flutter/material.dart';
import 'package:portafolio/models/categorias_model.dart';

final List<Categorias> categorias = [
  Categorias(
    nombre: 'Java',
    descripcion: 'Proyectos desarrollados en Java, enfocados en lógica robusta, backend estructurado y simulaciones educativas.',
    gradientColors: [Colors.pink, Colors.red],
    icon: Icons.code,
  ),
  Categorias(
    nombre: 'JavaScript',
    descripcion: 'Ideas e innovación en interfaces dinámicas, interactividad web y simulaciones visuales con narrativa técnica.',
    gradientColors: [Colors.blue, Colors.green],
    icon: Icons.javascript_sharp,
  ),
  Categorias(
    nombre: 'Flutter',
    descripcion: 'Componentes multiplataforma con diseño emocional, efectos visuales y layouts responsivos para apps educativas.',
    gradientColors: [Colors.cyan, Colors.indigo],
    icon: Icons.flutter_dash,
  ),
  Categorias(
    nombre: 'HTML & CSS',
    descripcion: 'Estructuras visuales claras, parametrización pedagógica y estilos adaptativos para experiencias memorables.',
    gradientColors: [Colors.orange, Colors.deepOrange],
    icon: Icons.web,
  ),
  Categorias(
    nombre: 'React',
    descripcion: 'Interfaces modulares con lógica declarativa, simulación de terminales y componentes reutilizables escalables.',
    gradientColors: [Colors.lightBlueAccent, Colors.blueGrey],
    icon: Icons.developer_mode,
  ),
  Categorias(
    nombre: 'PHP',
    descripcion: 'Soluciones backend con integración de métricas, automatización de logros y visualización de datos históricos.',
    gradientColors: [Colors.deepPurple, Colors.purpleAccent],
    icon: Icons.storage,
  ),
];