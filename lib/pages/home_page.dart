// lib/pages/home_page.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:dulce_detalle_app/app_theme.dart';
import 'package:dulce_detalle_app/services/bolo_builder_service.dart';

// Importamos todas las páginas a las que vamos a navegar
import 'package:dulce_detalle_app/pages/tematicas_page.dart';
import 'package:dulce_detalle_app/pages/empaque_page.dart';
import 'package:dulce_detalle_app/pages/juguetes_page.dart';
import 'package:dulce_detalle_app/pages/dulces_page.dart';
import 'package:dulce_detalle_app/pages/personalizacion_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Obtenemos una referencia a nuestro servicio
    final boloBuilderService = Provider.of<BoloBuilderService>(context, listen: false);

    // Función auxiliar para no repetir código
    void _navegarA(PaginaConfig puntoDePartida, Widget pagina) {
      boloBuilderService.iniciarNuevoBolo(puntoDePartida);
      Navigator.push(context, MaterialPageRoute(builder: (context) => pagina));
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dulce Detalle'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1,
          children: [
            HomeCard(
              imagePath: 'assets/images/tematicas.png',
              title: 'Temáticas',
              onTap: () => _navegarA(PaginaConfig.tematica, const TematicasPage()),
            ),
            HomeCard(
              imagePath: 'assets/images/empaque.png',
              title: 'Empaque',
              onTap: () => _navegarA(PaginaConfig.empaque, const EmpaquePage()),
            ),
            HomeCard(
              imagePath: 'assets/images/juguetes.png',
              title: 'Juguetes',
              onTap: () { /* El flujo de juguetes es especial, lo haremos después */ },
            ),
            HomeCard(
              imagePath: 'assets/images/dulces.png',
              title: 'Dulces',
              onTap: () => _navegarA(PaginaConfig.dulces, const DulcesPage()),
            ),
            HomeCard(
              imagePath: 'assets/images/personalizacion.png',
              title: 'Personalización',
              onTap: () => _navegarA(PaginaConfig.personalizacion, const PersonalizacionPage()),
            ),
            HomeCard(
              imagePath: 'assets/images/armado_rapido.png',
              title: 'Armado Rápido',
              onTap: () {},
            ),
            HomeCard(
              imagePath: 'assets/images/galeria.png',
              title: 'Galería de Ejemplos',
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}

// El widget HomeCard se queda igual que antes
class HomeCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final VoidCallback onTap;
  final bool isCompleted;

  const HomeCard({
    super.key,
    required this.imagePath,
    required this.title,
    required this.onTap,
    this.isCompleted = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        clipBehavior: Clip.antiAlias,
        elevation: 5,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: Image.asset(
                    imagePath,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(Icons.image_not_supported, size: 50, color: AppTheme.grisPardo);
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(10.0),
                  color: const Color.fromRGBO(255, 255, 255, 0.85),
                  child: Text(
                    title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: AppTheme.carbonSuave,
                    ),
                  ),
                ),
              ],
            ),
            if (isCompleted)
              const Positioned(
                bottom: 5,
                right: 5,
                child: Icon(Icons.check_circle, color: Colors.green, size: 28),
              ),
          ],
        ),
      ),
    );
  }
}