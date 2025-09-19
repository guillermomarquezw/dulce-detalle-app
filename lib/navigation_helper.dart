// lib/navigation_helper.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:dulce_detalle_app/services/bolo_builder_service.dart';

// Importamos TODAS las páginas de configuración
import 'package:dulce_detalle_app/pages/empaque_page.dart';
import 'package:dulce_detalle_app/pages/tematicas_page.dart';
import 'package:dulce_detalle_app/pages/juguetes_page.dart';
import 'package:dulce_detalle_app/pages/dulces_page.dart';
import 'package:dulce_detalle_app/pages/personalizacion_page.dart';
import 'package:dulce_detalle_app/pages/event_page.dart';


// Función central para navegar al siguiente paso
void navegarSiguientePaso(BuildContext context, PaginaConfig paginaActual) {
  final boloBuilder = Provider.of<BoloBuilderService>(context, listen: false);
  final siguientePaginaEnum = boloBuilder.obtenerSiguientePagina(paginaActual);

  if (siguientePaginaEnum != null) {
    // Usamos un switch para decidir a qué página navegar
    Widget paginaDestino;
    switch (siguientePaginaEnum) {
      case PaginaConfig.empaque:
        paginaDestino = const EmpaquePage();
        break;
      case PaginaConfig.tematica:
        paginaDestino = const TematicasPage();
        break;
      case PaginaConfig.juguetes:
        // La página de juguetes necesita el bolo, por ahora es un placeholder
        // paginaDestino = JuguetesPage(boloEnProgreso: boloBuilder.boloEnProgreso!);
        paginaDestino = const DulcesPage(); // Placeholder temporal
        break;
      case PaginaConfig.dulces:
        paginaDestino = const DulcesPage();
        break;
      case PaginaConfig.evento:
        paginaDestino = const EventPage();
        break;
      case PaginaConfig.personalizacion:
        paginaDestino = const PersonalizacionPage();
        break;
    }
    Navigator.push(context, MaterialPageRoute(builder: (context) => paginaDestino));
  } else {
    // Si no hay siguiente página, hemos terminado. Navegamos al carrito o a la página de evento.
    Navigator.push(context, MaterialPageRoute(builder: (context) => const EventPage()));
  }
}