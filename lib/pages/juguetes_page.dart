// lib/pages/juguetes_page.dart

import 'package:flutter/material.dart';
import 'package:dulce_detalle_app/models/bolo_model.dart'; // Importamos el modelo del Bolo

// Modelo para un Juguete individual
class Juguete {
  final String nombre;
  final double precio;
  const Juguete({required this.nombre, required this.precio});
}

// Datos de ejemplo para los juguetes
final List<Juguete> listaDeJuguetes = [
  const Juguete(nombre: 'Carro de carreras', precio: 15.0),
  const Juguete(nombre: 'Muñeca', precio: 20.0),
  const Juguete(nombre: 'Lotería', precio: 10.0),
  const Juguete(nombre: 'Pelota', precio: 8.0),
  const Juguete(nombre: 'Burbujas', precio: 12.0),
];

class JuguetesPage extends StatefulWidget {
  // Recibirá el bolo que configuramos en la página anterior
  final Bolo boloEnProgreso;

  const JuguetesPage({super.key, required this.boloEnProgreso});

  @override
  State<JuguetesPage> createState() => _JuguetesPageState();
}

class _JuguetesPageState extends State<JuguetesPage> {
  // Una lista para guardar los juguetes que el usuario vaya seleccionando
  final List<Juguete> juguetesSeleccionados = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Selecciona los Juguetes'),
        backgroundColor: Colors.purpleAccent,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: listaDeJuguetes.length,
        itemBuilder: (context, index) {
          final juguete = listaDeJuguetes[index];
          // Verificamos si el juguete actual está en nuestra lista de seleccionados
          final isSelected = juguetesSeleccionados.contains(juguete);

          return CheckboxListTile(
            title: Text(juguete.nombre),
            subtitle: Text('\$${juguete.precio.toStringAsFixed(2)} MXN'),
            value: isSelected,
            onChanged: (bool? value) {
              setState(() {
                if (value == true) {
                  // Si el checkbox se marca, añadimos el juguete a la lista
                  juguetesSeleccionados.add(juguete);
                } else {
                  // Si se desmarca, lo quitamos
                  juguetesSeleccionados.remove(juguete);
                }
              });
            },
          );
        },
      ),
      // Botón flotante para ir al siguiente paso
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // Lógica para ir a la página de "Dulces"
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