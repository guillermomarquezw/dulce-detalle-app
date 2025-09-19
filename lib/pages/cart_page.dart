// lib/pages/cart_page.dart

import 'package:flutter/material.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key}); // <-- La clave es este 'const'

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Carrito de Compras'),
      ),
      body: const Center(
        child: Text('Aquí verás tus productos'),
      ),
    );
  }
}