// lib/pages/account_page.dart

import 'package:flutter/material.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key}); // <-- La clave es este 'const'

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi Cuenta'),
      ),
      body: const Center(
        child: Text('Aquí verás tu perfil e historial'),
      ),
    );
  }
}