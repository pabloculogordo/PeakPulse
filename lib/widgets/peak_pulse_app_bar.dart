import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../config/theme.dart';
import '../services/auth_service.dart';

class PeakPulseAppBar extends StatelessWidget implements PreferredSizeWidget {
  final bool isTransparent;
  final VoidCallback? onMenuPressed;
  final double scrollProgress;
  final Function(String)? onNavTap;
  final String activeRoute;

  const PeakPulseAppBar({
    super.key,
    this.isTransparent = false,
    this.onMenuPressed,
    this.scrollProgress = 0,
    this.onNavTap,
    this.activeRoute = '/',
  });

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthService>().user;
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 800;
    final isDesktop = screenWidth >= 1100;

    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: isTransparent ? 0 : 15,
          sigmaY: isTransparent ? 0 : 15,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppBar(
              backgroundColor: isTransparent
                  ? Colors.transparent
                  : AppTheme.black.withValues(alpha: 0.75),
              elevation: 0,
              centerTitle: !isDesktop,
              leading: isDesktop
                  ? null
                  : IconButton(
                      icon: Icon(
                        Icons.menu,
                        color: AppTheme.white,
                        size: isMobile ? 24 : 28,
                      ),
                      onPressed:
                          onMenuPressed ??
                          () => Scaffold.of(context).openDrawer(),
                    ),
              title: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pushReplacementNamed(context, '/'),
                    child: Image.asset(
                      'assets/images/logo_new.png',
                      height: isMobile ? 35 : 45,
                      fit: BoxFit.contain,
                    ),
                  ),
                  if (isDesktop) ...[
                    const SizedBox(width: 48),
                    _NavButton(
                      text: 'INICIO',
                      route: '/',
                      isActive: activeRoute == '/',
                      onTap: () => onNavTap?.call('/'),
                    ),
                    _NavButton(
                      text: 'SERVICIOS',
                      route: '/services',
                      isActive: activeRoute == '/services',
                      onTap: () => onNavTap?.call('/services'),
                    ),
                    _NavButton(
                      text: 'PLANES',
                      route: '/subscription',
                      isActive: activeRoute == '/subscription',
                      onTap: () => onNavTap?.call('/subscription'),
                    ),
                    _NavButton(
                      text: 'AR/VR',
                      route: '/ar-vr',
                      isActive: activeRoute == '/ar-vr',
                      onTap: () => onNavTap?.call('/ar-vr'),
                    ),
                  ],
                ],
              ),
              actions: [
                _buildUserSymbol(context, user, isMobile),
                SizedBox(width: isMobile ? 8 : 24),
              ],
            ),
            // Scroll Progress Line
            if (!isTransparent)
              Container(
                height: 2,
                alignment: Alignment.centerLeft,
                child: FractionallySizedBox(
                  widthFactor: scrollProgress.clamp(0.0, 1.0),
                  child: Container(color: AppTheme.orange),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildUserSymbol(BuildContext context, dynamic user, bool isMobile) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, user != null ? '/dashboard' : '/auth');
      },
      child: Container(
        width: isMobile ? 32 : 40,
        height: isMobile ? 32 : 40,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppTheme.orange, Color(0xFFFF9D00)],
          ),
          boxShadow: [
            BoxShadow(
              color: AppTheme.orange.withValues(alpha: 0.3),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
          border: Border.all(
            color: AppTheme.white.withValues(alpha: 0.2),
            width: 1.5,
          ),
        ),
        child: ClipOval(
          child: user?.avatarUrl != null
              ? Image.network(
                  user!.avatarUrl!,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) =>
                      _buildPlaceholder(user, isMobile),
                )
              : _buildPlaceholder(user, isMobile),
        ),
      ),
    );
  }

  Widget _buildPlaceholder(dynamic user, bool isMobile) {
    return Center(
      child: Icon(
        Icons.person_outline,
        color: AppTheme.black,
        size: isMobile ? 18 : 22,
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 2);
}

class _NavButton extends StatelessWidget {
  final String text;
  final String route;
  final bool isActive;

  final VoidCallback? onTap;

  const _NavButton({
    required this.text,
    required this.route,
    this.isActive = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: InkWell(
        onTap: onTap ?? () => Navigator.pushNamed(context, route),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              text,
              style: AppTheme.navText.copyWith(
                color: isActive ? AppTheme.orange : AppTheme.white,
                fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                letterSpacing: 1.2,
              ),
            ),
            if (isActive)
              Container(
                margin: const EdgeInsets.only(top: 4),
                height: 2,
                width: 20,
                color: AppTheme.orange,
              ),
          ],
        ),
      ),
    );
  }
}
