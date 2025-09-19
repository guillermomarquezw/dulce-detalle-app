// lib/services/cart_service.dart

import 'package:flutter/material.dart';
import 'package:dulce_detalle_app/models/bolo_model.dart';

class CartService extends ChangeNotifier {
  final List<Bolo> _items = [];
  List<Bolo> get items => _items;

  void add(Bolo bolo) {
    _items.add(bolo);
    notifyListeners();
  }
}