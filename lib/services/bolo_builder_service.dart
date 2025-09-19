// lib/services/bolo_builder_service.dart

import 'package:flutter/material.dart';
import 'package:dulce_detalle_app/models/bolo_model.dart';
// Importamos los archivos donde están definidos Tematica y Juguete
import 'package:dulce_detalle_app/pages/tematicas_page.dart';
import 'package:dulce_detalle_app/pages/juguetes_page.dart';

enum PaginaConfig { empaque, tematica, juguetes, dulces, evento, personalizacion }

class BoloBuilderService extends ChangeNotifier {
  Bolo? _boloEnProgreso;
  Bolo? get boloEnProgreso => _boloEnProgreso;

  final List<PaginaConfig> _flujoCompleto = [
    PaginaConfig.empaque,
    PaginaConfig.tematica,
    PaginaConfig.juguetes,
    PaginaConfig.dulces,
    PaginaConfig.evento,
    PaginaConfig.personalizacion,
  ];

  List<PaginaConfig> _flujoActual = [];

  void iniciarNuevoBolo(PaginaConfig puntoDePartida) {
    _boloEnProgreso = Bolo();
    int startIndex = _flujoCompleto.indexOf(puntoDePartida);
    _flujoActual = _flujoCompleto.sublist(startIndex)
      ..addAll(_flujoCompleto.sublist(0, startIndex));
    notifyListeners();
  }

  PaginaConfig? obtenerSiguientePagina(PaginaConfig paginaActual) {
    int currentIndex = _flujoActual.indexOf(paginaActual);
    if (currentIndex < _flujoActual.length - 1) {
      return _flujoActual[currentIndex + 1];
    }
    return null;
  }

  void setTematica(Tematica tematica, String subTematica, Color color) {
    if (_boloEnProgreso == null) return;
    _boloEnProgreso!.tematica = tematica;
    _boloEnProgreso!.subTematica = subTematica;
    _boloEnProgreso!.color = color;
    notifyListeners();
  }

  void setJuguetes(List<Juguete> juguetes) {
    if (_boloEnProgreso == null) return;
    _boloEnProgreso!.juguetes = juguetes;
    notifyListeners();
  }

  bool get isTematicaCompleta => _boloEnProgreso?.tematica != null;
  bool get isJuguetesCompleto => _boloEnProgreso?.juguetes.isNotEmpty ?? false;

  void reset() {
    _boloEnProgreso = null;
    _flujoActual = [];
    notifyListeners();
  }
}