// lib/pages/tematicas_page.dart

import 'package:flutter/material.dart';
import 'package:dulce_detalle_app/pages/tematica_detalle_page.dart'; // Importamos la nueva página

// 1. MODELO DE DATOS: Define cómo se ve un objeto "Temática"
class Tematica {
  final String nombre;
  final String urlImagen;

  // El constructor debe ser 'const' para que funcione correctamente
  const Tematica({required this.nombre, required this.urlImagen});
}

// 2. DATOS DE EJEMPLO: Una lista de temáticas para mostrar
final List<Tematica> listaDeTematicas = [
  const Tematica(nombre: 'Toy Story', urlImagen: 'https://i.imgur.com/4Yf8Jt7.jpg'),
  const Tematica(nombre: 'Mickey Mouse', urlImagen: 'https://i.imgur.com/sI9CT4R.jpg'),
  const Tematica(nombre: 'Paw Patrol', urlImagen: 'https://i.imgur.com/Aq3x0bH.jpg'),
  const Tematica(nombre: 'Princesas', urlImagen: 'https://i.imgur.com/aO1zXNB.jpg'),
  const Tematica(nombre: 'Superhéroes', urlImagen: 'https://i.imgur.com/tO3aL9S.jpg'),
  const Tematica(nombre: 'Frozen', urlImagen: 'https://i.imgur.com/N2p7A2V.jpg'),
];

// 3. LA PANTALLA: El widget que construye la página
class TematicasPage extends StatelessWidget {
  const TematicasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Elige una Temática'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: listaDeTematicas.length,
        itemBuilder: (BuildContext context, int index) {
          final tematica = listaDeTematicas[index];
          return TematicaCard(tematica: tematica);
        },
      ),
    );
  }
}

// 4. WIDGET REUTILIZABLE: La tarjeta para cada temática
class TematicaCard extends StatelessWidget {
  final Tematica tematica;

  const TematicaCard({super.key, required this.tematica});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Card(
        elevation: 5,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          // ===== ¡AQUÍ ESTÁ LA PARTE IMPORTANTE! =====
          // Esta es la función onTap que navega a la página de detalle.
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => TematicaDetallePage(tematica: tematica),
              ),
            );
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.network(
                tematica.urlImagen,
                height: 180,
                fit: BoxFit.cover,
              ),
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Text(
                  tematica.nombre,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}