// lib/pages/tematica_detalle_page.dart

import 'package:flutter/material.dart';
import 'package:dulce_detalle_app/models/bolo_model.dart';
import 'package:dulce_detalle_app/pages/juguetes_page.dart';
import 'package:dulce_detalle_app/pages/tematicas_page.dart';

// Lo convertimos a un StatefulWidget
class TematicaDetallePage extends StatefulWidget {
  final Tematica tematica;

  const TematicaDetallePage({super.key, required this.tematica});

  @override
  State<TematicaDetallePage> createState() => _TematicaDetallePageState();
}

class _TematicaDetallePageState extends State<TematicaDetallePage> {
  // Variables para guardar la selección del usuario
  String? subTematicaSeleccionada;
  Color? colorSeleccionado;

  // Datos de ejemplo
  final List<String> subTematicas = ['Woody y Buzz', 'Jessie', 'Señor Cara de Papa'];
  final List<Color> gamaDeColores = [Colors.blue, Colors.red, Colors.yellow, Colors.green];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.tematica.nombre),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.network(
              widget.tematica.urlImagen,
              height: 250,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Personaliza tu bolo de ${widget.tematica.nombre}',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 24),

                  // SECCIÓN DE SUB-TEMÁTICA
                  const Text(
                    'Sub-temática:',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8.0,
                    children: subTematicas.map((subTematica) {
                      final isSelected = subTematicaSeleccionada == subTematica;
                      return ChoiceChip(
                        label: Text(subTematica),
                        selected: isSelected,
                        onSelected: (selected) {
                          setState(() {
                            subTematicaSeleccionada = subTematica;
                          });
                        },
                        selectedColor: Colors.blue[100],
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 24),

                  // SECCIÓN DE GAMA DE COLORES
                  const Text(
                    'Gama de colores:',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                   const SizedBox(height: 12),
                   Wrap(
                    spacing: 12.0,
                    children: gamaDeColores.map((color) {
                      final isSelected = colorSeleccionado == color;
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            colorSeleccionado = color;
                          });
                        },
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: color,
                            shape: BoxShape.circle,
                            border: isSelected ? Border.all(color: Colors.black, width: 3) : null,
                          ),
                        ),
                      );
                    }).toList(),
                   ),
                ],
              ),
            ),
            const SizedBox(height: 80),
          ],
        ),
      ),
      // ===== ESTE ES EL BOTÓN "SIGUIENTE" CORRECTO Y COMPLETO =====
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // 1. Validar que el usuario haya seleccionado opciones
          if (subTematicaSeleccionada == null || colorSeleccionado == null) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Por favor, selecciona una sub-temática y un color.'),
                backgroundColor: Colors.red,
              ),
            );
            return;
          }

          // 2. Crear el objeto Bolo con la configuración actual
          final boloConfigurado = Bolo(
            tematica: widget.tematica,
            subTematica: subTematicaSeleccionada!,
            color: colorSeleccionado!,
          );

          // 3. Navegar a la página de Juguetes
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => JuguetesPage(boloEnProgreso: boloConfigurado),
            ),
          );
        },
        label: const Text('Siguiente'),
        icon: const Icon(Icons.arrow_forward_ios),
        backgroundColor: Colors.pinkAccent,
        foregroundColor: Colors.white,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}