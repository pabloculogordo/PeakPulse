import 'package:flutter/material.dart';
import '../../config/theme.dart';
import '../../widgets/peak_pulse_app_bar.dart';
import '../../widgets/app_drawer.dart';

class TermsPage extends StatelessWidget {
  const TermsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.white,
      drawer: const AppDrawer(),
      appBar: const PeakPulseAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Términos y Condiciones', style: AppTheme.headingLarge),
            const SizedBox(height: 24),
            Text(
              'Bienvenido a PeakPulse. Al usar nuestra app, aceptas estos términos.',
              style: AppTheme.bodyLarge,
            ),
            const SizedBox(height: 16),
            const Text(
              '1. Uso del Servicio\nDebes usar el servicio de manera responsable y legal.',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 16),
            const Text(
              '2. Suscripciones\nLas suscripciones se renuevan automáticamente a menos que las canceles.',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 16),
            const Text(
              '3. Responsabilidad\nConsulta a un médico antes de comenzar cualquier programa de ejercicios. PeakPulse no se hace responsable de lesiones.',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 40),
            Text('Última actualización: Enero 2026', style: AppTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}
