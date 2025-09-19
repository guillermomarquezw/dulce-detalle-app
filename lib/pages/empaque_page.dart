// lib/pages/empaque_page.dart

import 'package:flutter/material.dart';

// 1. Modelo para el Empaque
class Empaque {
  final String nombre;
  final String imagenPath; // Usaremos imágenes locales
  final double precio;

  const Empaque({required this.nombre, required this.imagenPath, required this.precio});
}

// 2. Datos de ejemplo
final List<Empaque> listaDeEmpaques = [
  const Empaque(nombre: 'Bolsa de Celofán', imagenPath: 'assets/images/empaque_celofan.png', precio: 5.0),
  const Empaque(nombre: 'Caja de Cartón', imagenPath: 'assets/images/empaque_caja.png', precio: 12.0),
  const Empaque(nombre: 'Bolsa Ecológica', imagenPath: 'assets/images/empaque_ecologico.png', precio: 15.0),
  const Empaque(nombre: 'Frasco de Vidrio', imagenPath: 'assets/images/empaque_frasco.png', precio: 25.0),
];

// 3. La Página (Stateful para recordar la selección)
class EmpaquePage extends StatefulWidget {
  const EmpaquePage({super.key});

  @override
  State<EmpaquePage> createState() => _EmpaquePageState();
}

class _EmpaquePageState extends State<EmpaquePage> {
  Empaque? empaqueSeleccionado;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Selecciona el Empaque'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8.0),
        itemCount: listaDeEmpaques.length,
        itemBuilder: (context, index) {
          final empaque = listaDeEmpaques[index];
          final isSelected = empaqueSeleccionado == empaque;

          return Card(
            color: isSelected ? Colors.green[100] : null, // Resalta la selección
            child: ListTile(
              leading: Image.asset(empaque.imagenPath, width: 50, height: 50, fit: BoxFit.cover),
              title: Text(empaque.nombre, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('\$${empaque.precio.toStringAsFixed(2)} MXN'),
              onTap: () {
                setState(() {
                  empaqueSeleccionado = empaque;
                });
              },
              trailing: isSelected ? const Icon(Icons.check_circle, color: Colors.green) : null,
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // Lógica para ir al siguiente paso del flujo
          if (empaqueSeleccionado == null) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Por favor, selecciona un tipo de empaque.'), backgroundColor: Colors.red),
            );
            return;
          }
          // Aquí conectaremos con el servicio de flujo
        },
        label: const Text('Siguiente'),
        icon: const Icon(Icons.arrow_forward_ios),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}