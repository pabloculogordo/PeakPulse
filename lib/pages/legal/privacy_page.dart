import 'package:flutter/material.dart';
import '../../config/theme.dart';
import '../../widgets/peak_pulse_app_bar.dart';
import '../../widgets/app_drawer.dart';

class PrivacyPage extends StatelessWidget {
  const PrivacyPage({super.key});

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
            Text('Política de Privacidad', style: AppTheme.headingLarge),
            const SizedBox(height: 24),
            Text(
              'En PeakPulse, valoramos tu privacidad. Esta política describe cómo recopilamos y usamos tu información.',
              style: AppTheme.bodyLarge,
            ),
            const SizedBox(height: 16),
            const Text(
              '1. Recopilación de Datos\nRecopilamos información que nos proporcionas directamente, como tu nombre, email y datos de entrenamiento.',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 16),
            const Text(
              '2. Uso de la Información\nUsamos tu información para personalizar tus entrenamientos y mejorar nuestros servicios.',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 16),
            const Text(
              '3. Compartir Información\nNo vendemos tu información personal a terceros.',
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
