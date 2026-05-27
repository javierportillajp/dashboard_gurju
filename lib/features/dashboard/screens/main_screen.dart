import 'package:flutter/material.dart';

import '../../esquemas/screens/esquemas_screen.dart';

import '../../seguridad_instalaciones/screens/seguridad_instalaciones_screen.dart';

import 'dashboard_screen.dart';
import 'parte_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  final List<String> titulos = [
    'PERSONAL',
    'SEGURIDAD INSTALACIONES',
    'ESQUEMAS DE PROTECCIÓN',
    'PARTE',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF081120),
      body: IndexedStack(
        index: currentIndex,
        children: [
          const DashboardScreen(),

          // =====================================
          // SEGURIDAD INSTALACIONES
          // =====================================

          const SeguridadInstalacionesScreen(),

          // =====================================
          // ESQUEMAS
          // =====================================

          EsquemasScreen(),

          // =====================================
          // PARTE
          // =====================================

          ParteScreen(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.people),
            label: 'Personal',
          ),
          NavigationDestination(
            icon: Icon(Icons.security),
            label: 'S. Inst.',
          ),
          NavigationDestination(
            icon: Icon(Icons.shield),
            label: 'Esquemas',
          ),
          NavigationDestination(
            icon: Icon(Icons.description),
            label: 'Parte',
          ),
        ],
      ),
    );
  }
}
