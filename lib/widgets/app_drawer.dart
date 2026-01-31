import 'package:flutter/material.dart';
import '../config/theme.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppTheme.black,
      child: Column(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(gradient: AppTheme.primaryGradient),
            child: SizedBox(
              width: double.infinity,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'PEAKPULSE',
                    style: AppTheme.headingMedium.copyWith(
                      color: AppTheme.black,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'MENU',
                    style: AppTheme.bodySmall.copyWith(
                      color: AppTheme.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
          _buildDrawerItem(context, 'INICIO', '/', Icons.home_outlined),
          _buildDrawerItem(
            context,
            'SERVICIOS',
            '/services',
            Icons.fitness_center_outlined,
          ),
          _buildDrawerItem(
            context,
            'PLANES',
            '/subscription',
            Icons.card_membership_outlined,
          ),
          _buildDrawerItem(
            context,
            'AR/VR',
            '/ar-vr',
            Icons.view_in_ar_outlined,
          ),
          _buildDrawerItem(context, 'CONTACTO', '/contact', Icons.mail_outline),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.all(24),
            child: OutlinedButton(
              onPressed: () => Navigator.pushNamed(context, '/auth'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppTheme.white,
                side: const BorderSide(color: AppTheme.orange),
                padding: const EdgeInsets.symmetric(
                  horizontal: 0,
                  vertical: 16,
                ),
                minimumSize: const Size(double.infinity, 50),
              ),
              child: Text(
                'ACCEDER',
                style: AppTheme.buttonText.copyWith(color: AppTheme.white),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(
    BuildContext context,
    String title,
    String route,
    IconData icon,
  ) {
    final isActive = ModalRoute.of(context)?.settings.name == route;
    return ListTile(
      leading: Icon(icon, color: isActive ? AppTheme.orange : AppTheme.white),
      title: Text(
        title,
        style: AppTheme.headingSmall.copyWith(
          fontSize: 18,
          color: isActive ? AppTheme.orange : AppTheme.white,
        ),
      ),
      selected: isActive,
      onTap: () {
        Navigator.pop(context); // Close drawer
        if (!isActive) {
          Navigator.pushNamed(context, route);
        }
      },
    );
  }
}
