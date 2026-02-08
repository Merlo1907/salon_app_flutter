import 'package:flutter/material.dart';
import '../models/service_model.dart';

class DetailScreen extends StatelessWidget {
  final Service service;

  const DetailScreen({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(service.nombre)),
      body: Column(
        children: [
          // Espacio para una futura imagen
          Container(
            height: 250,
            width: double.infinity,
            color: Colors.purple.shade50,
            child: Icon(service.icon, size: 100, color: Colors.purple),
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  service.nombre,
                  style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                // Aquí es donde ahora mostramos el precio y duración
                Row(
                  children: [
                    Chip(
                      label: Text(service.precio),
                      avatar: const Icon(Icons.attach_money, size: 18),
                    ),
                    const SizedBox(width: 10),
                    Chip(
                      label: Text(service.duracion),
                      avatar: const Icon(Icons.timer, size: 18),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                const Text(
                  "Descripción del servicio",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                const Text(
                  "Aquí puedes poner una descripción detallada de lo que incluye el servicio para convencer a tus clientas.",
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ),
              ],
            ),
          ),
          const Spacer(), // Empuja el botón hacia abajo
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                onPressed: () {
                  // Aquí irá la lógica de agendar
                },
                child: const Text("Reservar Cita", style: TextStyle(fontSize: 18)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}