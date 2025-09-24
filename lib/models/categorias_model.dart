import 'package:flutter/material.dart';

class Categorias {
  final String nombre;
  final String descripcion;
  final List<Color> gradientColors;
  final IconData icon;

  Categorias({
    required this.nombre,
    required this.descripcion,
    required this.gradientColors,
    required this.icon,
  });
}