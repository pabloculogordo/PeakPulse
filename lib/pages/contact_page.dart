import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../config/theme.dart';
import '../widgets/app_drawer.dart';
import '../widgets/peak_pulse_app_bar.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.white,
      drawer: const AppDrawer(),
      appBar: const PeakPulseAppBar(),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isDesktop = constraints.maxWidth > 900;

          if (isDesktop) {
            return Row(
              children: [
                Expanded(flex: 4, child: _buildContactInfo(context)),
                Expanded(flex: 6, child: _buildContactForm(context)),
              ],
            );
          } else {
            return SingleChildScrollView(
              child: Column(
                children: [
                  _buildContactInfo(context),
                  _buildContactForm(context),
                ],
              ),
            );
          }
        },
      ),
    );
  }

  Widget _buildContactInfo(BuildContext context) {
    return Container(
      color: AppTheme.black,
      padding: const EdgeInsets.all(40),
      height:
          600, // Fixed minimum height for desktop, variable for mobile needs
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'ESTAMOS\nAQUÍ',
            style: AppTheme.headingLarge.copyWith(
              color: AppTheme.white,
              fontSize: 56,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Visita nuestra sede central o contáctanos digitalmente.',
            style: AppTheme.bodyLarge.copyWith(color: AppTheme.alabasterGrey),
          ),
          const SizedBox(height: 60),

          _ContactItem(
            icon: Icons.location_on,
            title: 'UBICACIÓN',
            content: 'Calle Gran Vía 1, Madrid',
            subContent: '28013, España',
          ),
          const SizedBox(height: 32),
          _ContactItem(
            icon: Icons.email,
            title: 'EMAIL',
            content: 'info@peakpulse.com',
            subContent: 'Soporte 24/7',
          ),
          const SizedBox(height: 32),
          _ContactItem(
            icon: Icons.phone,
            title: 'TELÉFONO',
            content: '+34 900 123 456',
            subContent: 'Lunes a Viernes, 9am - 9pm',
          ),

          const Spacer(),
          Row(
            children: [
              _SocialIcon(Icons.camera_alt),
              const SizedBox(width: 16),
              _SocialIcon(Icons.video_collection),
              const SizedBox(width: 16),
              _SocialIcon(Icons.alternate_email),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildContactForm(BuildContext context) {
    return Container(
      color: AppTheme.white,
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 60),
      alignment: Alignment.center,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('ENVÍANOS UN MENSAJE', style: AppTheme.headingMedium),
            const SizedBox(height: 8),
            Container(height: 4, width: 40, color: AppTheme.orange),
            const SizedBox(height: 40),

            const TextField(
              decoration: InputDecoration(
                labelText: 'NOMBRE COMPLETO',
                filled: false,
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: AppTheme.orange, width: 2),
                ),
              ),
            ),
            const SizedBox(height: 24),
            const TextField(
              decoration: InputDecoration(
                labelText: 'EMAIL',
                filled: false,
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: AppTheme.orange, width: 2),
                ),
              ),
            ),
            const SizedBox(height: 24),
            const TextField(
              maxLines: 3,
              decoration: InputDecoration(
                labelText: 'TU MENSAJE',
                alignLabelWithHint: true,
                filled: false,
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: AppTheme.orange, width: 2),
                ),
              ),
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Mensaje enviado. Nos pondremos en contacto contigo.',
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.black,
                  foregroundColor: AppTheme.white,
                ),
                child: const Text('ENVIAR CONSULTA'),
              ),
            ),
          ],
        ).animate().fadeIn(duration: 800.ms).slideY(begin: 0.1),
      ),
    );
  }
}

class _ContactItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String content;
  final String subContent;

  const _ContactItem({
    required this.icon,
    required this.title,
    required this.content,
    required this.subContent,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppTheme.white.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: AppTheme.orange, size: 24),
        ),
        const SizedBox(width: 20),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: AppTheme.bodySmall.copyWith(
                color: AppTheme.white.withValues(alpha: 0.5),
              ),
            ),
            Text(
              content,
              style: AppTheme.headingSmall.copyWith(
                color: AppTheme.white,
                fontSize: 18,
              ),
            ),
            Text(
              subContent,
              style: AppTheme.bodySmall.copyWith(
                color: AppTheme.white.withValues(alpha: 0.7),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _SocialIcon extends StatelessWidget {
  final IconData icon;
  const _SocialIcon(this.icon);

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {},
      icon: Icon(icon, color: AppTheme.white.withValues(alpha: 0.7)),
      hoverColor: AppTheme.orange.withValues(alpha: 0.2),
    );
  }
}
