import 'package:flutter/material.dart';

class Service {
  final String nombre;
  final String precio;
  final String duracion;
  final IconData icon;

  Service({
    required this.nombre,
    required this.precio,
    required this.duracion,
    required this.icon,
  });
}