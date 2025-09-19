// lib/models/bolo_model.dart

import 'package:flutter/material.dart';
import 'package:dulce_detalle_app/pages/tematicas_page.dart';
import 'package:dulce_detalle_app/pages/juguetes_page.dart';
// Más adelante importaremos los modelos de empaque, dulces, etc.

class Bolo {
  // Las propiedades ahora pueden ser nulas (opcionales)
  Tematica? tematica;
  String? subTematica;
  Color? color;
  // Nuevas propiedades
  // Empaque? empaque;
  List<Juguete> juguetes;
  // List<Dulce> dulces;
  double precioTotal;

  Bolo({
    this.tematica,
    this.subTematica,
    this.color,
    // this.empaque,
    List<Juguete>? juguetes, // Se inicializa como lista vacía si es nulo
    this.precioTotal = 0.0,
  }) : this.juguetes = juguetes ?? [];
}