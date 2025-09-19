// lib/main.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:dulce_detalle_app/app_theme.dart'; // Importa el tema
import 'package:dulce_detalle_app/services/cart_service.dart';
import 'package:dulce_detalle_app/services/bolo_builder_service.dart';
import 'pages/home_page.dart';
import 'pages/cart_page.dart';
import 'pages/event_page.dart';
import 'pages/account_page.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => CartService()),
        ChangeNotifierProvider(create: (context) => BoloBuilderService()),
      ],
      child: const DulceDetalleApp(),
    ),
  );
}

class DulceDetalleApp extends StatelessWidget {
  const DulceDetalleApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dulce Detalle',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme, // Usa el tema importado
      home: const MainScreen(),
    );
  }
}

// ... El resto del código de MainScreen se queda igual
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  static const List<Widget> _widgetOptions = <Widget>[
    HomePage(),
    CartPage(),
    EventPage(),
    AccountPage(),
  ];
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: _widgetOptions.elementAt(_selectedIndex)),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Carrito'),
          BottomNavigationBarItem(icon: Icon(Icons.event), label: 'Evento'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Cuenta'),
        ],
        currentIndex: _selectedIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppTheme.oroRosa, // Usamos el color del tema
        onTap: _onItemTapped,
      ),
    );
  }
}