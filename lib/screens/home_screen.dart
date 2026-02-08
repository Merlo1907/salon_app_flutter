import 'package:flutter/material.dart';
import '../models/service_model.dart';
import '../widgets/service_card.dart';
import 'detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Service> services = [
      Service(nombre: "Corte", precio: "L. 300", duracion: "45 min", icon: Icons.content_cut),
      Service(nombre: "Manicure", precio: "L. 450", duracion: "60 min", icon: Icons.brush),
      Service(nombre: "Tinte", precio: "L. 1200", duracion: "120 min", icon: Icons.color_lens),
      Service(nombre: "Spa", precio: "L. 500", duracion: "50 min", icon: Icons.spa),
      Service(nombre: "Maquillaje", precio: "L. 800", duracion: "60 min", icon: Icons.face),
      Service(nombre: "Peinado", precio: "L. 400", duracion: "40 min", icon: Icons.auto_awesome),
    ];

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              // Encabezado tipo Bienvenida
              const Text("Hola, ¡Bienvenida! ✨", style: TextStyle(fontSize: 16)),
              const Text("Elige tu servicio", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              
              const SizedBox(height: 20),
              
              // BARRA DE BÚSQUEDA (Search Bar)
              TextField(
                decoration: InputDecoration(
                  hintText: "Buscar servicio...",
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.grey.shade100,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 25),
              const Text("Categorías", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 15),

              // LA CUADRÍCULA (GridView)
              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, // 2 columnas como en la imagen
                    crossAxisSpacing: 15,
                    mainAxisSpacing: 15,
                    childAspectRatio: 0.85, // Ajusta esto para hacer los cuadros más altos o bajos
                  ),
                  itemCount: services.length,
                  itemBuilder: (context, index) {
                    return ServiceCard(
                    service: services[index],
                    onTap: () {
                      // ESTA ES LA NAVEGACIÓN
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailScreen(service: services[index]),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}