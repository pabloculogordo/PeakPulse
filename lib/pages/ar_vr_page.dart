import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../config/theme.dart';
import '../widgets/app_drawer.dart';
import '../widgets/peak_pulse_app_bar.dart';

class ArVrPage extends StatelessWidget {
  const ArVrPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.black,
      extendBodyBehindAppBar: true,
      drawer: const AppDrawer(),
      appBar: const PeakPulseAppBar(isTransparent: true),
      body: Stack(
        children: [
          // Global Background Gradient
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF000000),
                    Color(0xFF14213D),
                    Color(0xFF000000),
                  ],
                ),
              ),
            ),
          ),

          SingleChildScrollView(
            child: Column(
              children: [
                _buildImmersiveHero(context),
                _buildTechSpecs(),
                _buildInteractiveDemo(),
                _buildFooterCTA(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImmersiveHero(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.9,
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.network(
              'https://images.unsplash.com/photo-1622979135225-d2ba269fb1ac?w=1200',
              fit: BoxFit.cover,
            ),
          ),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppTheme.orange.withValues(alpha: 0.3),
                    AppTheme.black,
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppTheme.orange),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    'FUTURE READY',
                    style: AppTheme.buttonText.copyWith(color: AppTheme.orange),
                  ),
                ).animate().fadeIn().slideX(),
                const SizedBox(height: 24),
                Text(
                  'REALIDAD\nAUMENTADA',
                  style: AppTheme.headingXL.copyWith(
                    color: AppTheme.white,
                    fontSize: 80,
                    height: 0.9,
                  ),
                ).animate().fadeIn(delay: 200.ms).slideX(begin: -0.1),
                const SizedBox(height: 32),
                Text(
                  'Datos biométricos en tu retina. Entornos virtuales inmersivos.\nEl gimnasio ya no tiene límites físicos.',
                  style: AppTheme.bodyLarge.copyWith(
                    color: AppTheme.alabasterGrey,
                  ),
                ).animate().fadeIn(delay: 400.ms),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTechSpecs() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'ESPECIFICACIONES',
            style: AppTheme.headingMedium.copyWith(color: AppTheme.white),
          ),
          const SizedBox(height: 16),
          Container(height: 2, width: 60, color: AppTheme.orange),
          const SizedBox(height: 60),

          _buildSpecItem(
            '01',
            'HUD BIOMÉTRICO',
            'Visualización head-up de ritmo cardíaco, potencia y calorías en tiempo real.',
            Icons.remove_red_eye,
          ),
          _buildSpecItem(
            '02',
            'CORRECCIÓN POSTURAL IA',
            'Mocaption de 32 puntos para analizar tu forma y prevenir lesiones al instante.',
            Icons.accessibility_new,
          ),
          _buildSpecItem(
            '03',
            'ENTORNOS VIRTUALES',
            'Entrena en Marte, Tokio o los Alpes. Renderizado 8K a 120fps.',
            Icons.public,
          ),
        ],
      ),
    );
  }

  Widget _buildSpecItem(String num, String title, String desc, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 40),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            num,
            style: AppTheme.headingMedium.copyWith(color: AppTheme.orange),
          ),
          const SizedBox(width: 24),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTheme.headingSmall.copyWith(color: AppTheme.white),
                ),
                const SizedBox(height: 8),
                Text(
                  desc,
                  style: AppTheme.bodyMedium.copyWith(
                    color: AppTheme.alabasterGrey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 600.ms).slideX(begin: 0.1);
  }

  Widget _buildInteractiveDemo() {
    return Container(
      height: 400,
      margin: const EdgeInsets.symmetric(vertical: 40),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background graphic
          Container(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                colors: [AppTheme.prussianBlue, AppTheme.black],
                radius: 0.8,
              ),
            ),
          ),
          // Content
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.play_circle_outline, size: 80, color: AppTheme.orange)
                  .animate(onPlay: (controller) => controller.repeat())
                  .scale(
                    begin: const Offset(1, 1),
                    end: const Offset(1.1, 1.1),
                    duration: 1500.ms,
                  )
                  .then()
                  .scale(
                    begin: const Offset(1.1, 1.1),
                    end: const Offset(1, 1),
                    duration: 1500.ms,
                  ),
              const SizedBox(height: 24),
              Text(
                'VER DEMOSTRACIÓN',
                style: AppTheme.buttonText.copyWith(
                  color: AppTheme.white,
                  letterSpacing: 2,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFooterCTA() {
    return Container(
      padding: const EdgeInsets.all(40),
      color: AppTheme.orange,
      width: double.infinity,
      child: Column(
        children: [
          Text(
            '¿LISTO PARA EL FUTURO?',
            style: AppTheme.headingLarge.copyWith(fontSize: 40),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Text(
            'Reserva una sesión de demostración gratuita en nuestros clubes.\nPara la experiencia AR completa, descarga nuestra app móvil.',
            style: AppTheme.bodyMedium.copyWith(color: AppTheme.alabasterGrey),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: AppTheme.black, width: 2),
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
            ),
            child: Text('RESERVAR SESIÓN VR', style: AppTheme.buttonText),
          ),
        ],
      ),
    );
  }
}
