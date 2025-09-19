// lib/pages/event_page.dart

import 'package:flutter/material.dart';

class EventPage extends StatelessWidget {
  const EventPage({super.key}); // <-- La clave es este 'const'

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Información del Evento'),
      ),
      body: const Center(
        child: Text('Aquí pedirás los datos de entrega'),
      ),
    );
  }
}