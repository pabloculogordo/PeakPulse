import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../config/theme.dart';
import '../services/auth_service.dart';
import '../models/session_model.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  final List<String> _navItems = [
    'Dashboard',
    'Sesiones',
    'Seguimiento',
    'AR/VR',
    'Mi Plan',
  ];

  @override
  Widget build(BuildContext context) {
    final authService = context.watch<AuthService>();

    if (!authService.isAuthenticated) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pushReplacementNamed(context, '/auth');
      });
      return const SizedBox();
    }

    return Scaffold(
      backgroundColor: AppTheme.alabasterGrey,
      body: Row(
        children: [
          // Sidebar
          _buildSidebar(authService),
          // Main content
          Expanded(child: _buildContent()),
        ],
      ),
    );
  }

  Widget _buildSidebar(AuthService authService) {
    return Container(
      width: 260,
      color: AppTheme.black,
      child: Column(
        children: [
          // Logo
          Padding(
            padding: const EdgeInsets.all(24),
            child: Image.asset('assets/images/logo.png', height: 45),
          ),
          const SizedBox(height: 16),

          // User info
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.prussianBlue,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: AppTheme.orange,
                  backgroundImage: authService.user?.avatarUrl != null
                      ? NetworkImage(authService.user!.avatarUrl!)
                      : null,
                  child: authService.user?.avatarUrl == null
                      ? Text(
                          (authService.user?.name ??
                                  authService.user?.email ??
                                  'U')[0]
                              .toUpperCase(),
                          style: AppTheme.headingSmall.copyWith(
                            color: AppTheme.black,
                            fontSize: 18,
                          ),
                        )
                      : null,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        authService.user?.name ?? 'Usuario',
                        style: AppTheme.bodyMedium.copyWith(
                          color: AppTheme.white,
                          fontWeight: FontWeight.w600,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      Container(
                        margin: const EdgeInsets.only(top: 4),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.orange,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          'PRO',
                          style: AppTheme.bodySmall.copyWith(
                            color: AppTheme.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 32),

          // Navigation items
          ...List.generate(
            _navItems.length,
            (index) => _NavItem(
              icon: _getNavIcon(index),
              label: _navItems[index],
              isSelected: _selectedIndex == index,
              onTap: () => setState(() => _selectedIndex = index),
            ),
          ),

          const Spacer(),

          // Logout button
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => authService.signOut(),
                icon: const Icon(Icons.logout, size: 18),
                label: const Text('CERRAR SESIÓN'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppTheme.white,
                  side: BorderSide(
                    color: AppTheme.white.withValues(alpha: 0.3),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  IconData _getNavIcon(int index) {
    switch (index) {
      case 0:
        return Icons.dashboard;
      case 1:
        return Icons.video_library;
      case 2:
        return Icons.insights;
      case 3:
        return Icons.view_in_ar;
      case 4:
        return Icons.card_membership;
      default:
        return Icons.circle;
    }
  }

  Widget _buildContent() {
    switch (_selectedIndex) {
      case 0:
        return _buildDashboardContent();
      case 1:
        return _buildSessionsContent();
      case 2:
        return _buildTrackingContent();
      case 3:
        return _buildARVRContent();
      case 4:
        return _buildPlanContent();
      default:
        return _buildDashboardContent();
    }
  }

  Widget _buildDashboardContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('¡Bienvenido de nuevo!', style: AppTheme.headingLarge),
                  Text(
                    'Aquí está tu resumen de actividad',
                    style: AppTheme.bodyMedium,
                  ),
                ],
              ),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.add),
                label: const Text('NUEVA SESIÓN'),
              ),
            ],
          ).animate().fadeIn(duration: 400.ms),
          const SizedBox(height: 32),

          // Stats cards
          Row(
                children: [
                  _StatCard(
                    icon: Icons.local_fire_department,
                    label: 'Calorías Hoy',
                    value: '1,247',
                    change: '+12%',
                    isPositive: true,
                  ),
                  const SizedBox(width: 20),
                  _StatCard(
                    icon: Icons.timer,
                    label: 'Tiempo Activo',
                    value: '2h 15m',
                    change: '+5%',
                    isPositive: true,
                  ),
                  const SizedBox(width: 20),
                  _StatCard(
                    icon: Icons.fitness_center,
                    label: 'Ejercicios',
                    value: '8',
                    change: '+3',
                    isPositive: true,
                  ),
                  const SizedBox(width: 20),
                  _StatCard(
                    icon: Icons.emoji_events,
                    label: 'Racha',
                    value: '15 días',
                    change: '🔥',
                    isPositive: true,
                  ),
                ],
              )
              .animate()
              .fadeIn(delay: 100.ms, duration: 400.ms)
              .slideY(begin: 0.1),

          const SizedBox(height: 32),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Progress chart
              Expanded(
                flex: 2,
                child:
                    Container(
                          height: 380,
                          padding: const EdgeInsets.all(24),
                          decoration: AppTheme.cardDecoration,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Progreso Semanal',
                                        style: AppTheme.headingSmall,
                                      ),
                                      Text(
                                        'Calorías quemadas esta semana',
                                        style: AppTheme.bodySmall,
                                      ),
                                    ],
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppTheme.alabasterGrey,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      'Esta semana',
                                      style: AppTheme.bodySmall,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 32),
                              Expanded(
                                child: BarChart(
                                  BarChartData(
                                    alignment: BarChartAlignment.spaceAround,
                                    maxY: 2000,
                                    barTouchData: BarTouchData(enabled: true),
                                    titlesData: FlTitlesData(
                                      show: true,
                                      bottomTitles: AxisTitles(
                                        sideTitles: SideTitles(
                                          showTitles: true,
                                          getTitlesWidget: (value, meta) {
                                            final days = [
                                              'Lun',
                                              'Mar',
                                              'Mié',
                                              'Jue',
                                              'Vie',
                                              'Sáb',
                                              'Dom',
                                            ];
                                            return Padding(
                                              padding: const EdgeInsets.only(
                                                top: 8,
                                              ),
                                              child: Text(
                                                days[value.toInt()],
                                                style: AppTheme.bodySmall,
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                      leftTitles: AxisTitles(
                                        sideTitles: SideTitles(
                                          showTitles: false,
                                        ),
                                      ),
                                      topTitles: AxisTitles(
                                        sideTitles: SideTitles(
                                          showTitles: false,
                                        ),
                                      ),
                                      rightTitles: AxisTitles(
                                        sideTitles: SideTitles(
                                          showTitles: false,
                                        ),
                                      ),
                                    ),
                                    borderData: FlBorderData(show: false),
                                    gridData: FlGridData(show: false),
                                    barGroups: [
                                      _makeBarGroup(0, 1200, false),
                                      _makeBarGroup(1, 1500, false),
                                      _makeBarGroup(2, 800, false),
                                      _makeBarGroup(3, 1800, false),
                                      _makeBarGroup(4, 1400, false),
                                      _makeBarGroup(5, 1600, false),
                                      _makeBarGroup(6, 1247, true),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                        .animate()
                        .fadeIn(delay: 200.ms, duration: 400.ms)
                        .slideX(begin: -0.05),
              ),

              const SizedBox(width: 24),

              // Upcoming sessions
              Expanded(
                child:
                    Container(
                          height: 380,
                          padding: const EdgeInsets.all(24),
                          decoration: AppTheme.cardDecoration,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Próximas Sesiones',
                                    style: AppTheme.headingSmall,
                                  ),
                                  TextButton(
                                    onPressed: () =>
                                        setState(() => _selectedIndex = 1),
                                    child: Text(
                                      'Ver todas',
                                      style: AppTheme.bodySmall.copyWith(
                                        color: AppTheme.orange,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              Expanded(
                                child: ListView.builder(
                                  itemCount: 3,
                                  itemBuilder: (context, index) {
                                    final session =
                                        SessionModel.demoSessions[index];
                                    return _UpcomingSessionCard(
                                      session: session,
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        )
                        .animate()
                        .fadeIn(delay: 300.ms, duration: 400.ms)
                        .slideX(begin: 0.05),
              ),
            ],
          ),

          const SizedBox(height: 32),

          // Quick actions and achievements
          Row(
            children: [
              // Quick Actions
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: AppTheme.cardDecoration,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Acciones Rápidas', style: AppTheme.headingSmall),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          _QuickAction(
                            icon: Icons.play_circle,
                            label: 'Iniciar\nEntrenamiento',
                            color: AppTheme.orange,
                          ),
                          const SizedBox(width: 16),
                          _QuickAction(
                            icon: Icons.calendar_today,
                            label: 'Reservar\nClase',
                            color: AppTheme.prussianBlue,
                          ),
                          const SizedBox(width: 16),
                          _QuickAction(
                            icon: Icons.restaurant,
                            label: 'Registrar\nComida',
                            color: Colors.green,
                          ),
                          const SizedBox(width: 16),
                          _QuickAction(
                            icon: Icons.person,
                            label: 'Contactar\nEntrenador',
                            color: Colors.purple,
                          ),
                        ],
                      ),
                    ],
                  ),
                ).animate().fadeIn(delay: 400.ms, duration: 400.ms),
              ),
              const SizedBox(width: 24),
              // Achievements
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: AppTheme.cardDecoration,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Logros Recientes',
                            style: AppTheme.headingSmall,
                          ),
                          TextButton(
                            onPressed: () {},
                            child: Text(
                              'Ver todos',
                              style: AppTheme.bodySmall.copyWith(
                                color: AppTheme.orange,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _AchievementBadge(
                            icon: Icons.local_fire_department,
                            label: 'En Llamas',
                            color: AppTheme.orange,
                          ),
                          _AchievementBadge(
                            icon: Icons.fitness_center,
                            label: 'Fuerza',
                            color: AppTheme.prussianBlue,
                          ),
                          _AchievementBadge(
                            icon: Icons.directions_run,
                            label: 'Maratón',
                            color: Colors.green,
                          ),
                          _AchievementBadge(
                            icon: Icons.star,
                            label: 'Constante',
                            color: Colors.grey,
                            isLocked: true,
                          ),
                        ],
                      ),
                    ],
                  ),
                ).animate().fadeIn(delay: 500.ms, duration: 400.ms),
              ),
            ],
          ),
        ],
      ),
    );
  }

  BarChartGroupData _makeBarGroup(int x, double y, bool isToday) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          color: isToday
              ? AppTheme.orange
              : AppTheme.prussianBlue.withValues(alpha: 0.6),
          width: 28,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(4),
            topRight: Radius.circular(4),
          ),
        ),
      ],
    );
  }

  Widget _buildSessionsContent() {
    final sessions = SessionModel.demoSessions;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Sesiones Online', style: AppTheme.headingLarge),
          Text('Entrena desde cualquier lugar', style: AppTheme.bodyMedium),
          const SizedBox(height: 32),

          // Filters
          Row(
            children: [
              _FilterChip(label: 'Todas', isSelected: true),
              _FilterChip(label: 'En Vivo', isSelected: false),
              _FilterChip(label: 'Cardio', isSelected: false),
              _FilterChip(label: 'Fuerza', isSelected: false),
              _FilterChip(label: 'Yoga', isSelected: false),
            ],
          ),
          const SizedBox(height: 32),

          // Sessions grid
          Wrap(
            spacing: 24,
            runSpacing: 24,
            children: sessions.map((s) => _SessionCard(session: s)).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildTrackingContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Seguimiento Digital', style: AppTheme.headingLarge),
          Text('Monitoriza tu progreso en detalle', style: AppTheme.bodyMedium),
          const SizedBox(height: 32),

          Row(
            children: [
              Expanded(
                child: _TrackingCard(
                  title: 'Peso',
                  value: '75.2 kg',
                  change: '-2.3 kg',
                  isPositive: true,
                  icon: Icons.monitor_weight,
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: _TrackingCard(
                  title: 'Masa Muscular',
                  value: '38.5 kg',
                  change: '+1.2 kg',
                  isPositive: true,
                  icon: Icons.fitness_center,
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: _TrackingCard(
                  title: 'Grasa Corporal',
                  value: '18.3%',
                  change: '-2.1%',
                  isPositive: true,
                  icon: Icons.pie_chart,
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: _TrackingCard(
                  title: 'IMC',
                  value: '23.1',
                  change: 'Normal',
                  isPositive: true,
                  icon: Icons.straighten,
                ),
              ),
            ],
          ),

          const SizedBox(height: 32),

          Container(
            height: 400,
            padding: const EdgeInsets.all(24),
            decoration: AppTheme.cardDecoration,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Evolución del Peso', style: AppTheme.headingSmall),
                const SizedBox(height: 24),
                Expanded(
                  child: LineChart(
                    LineChartData(
                      gridData: FlGridData(
                        show: true,
                        drawVerticalLine: false,
                        horizontalInterval: 5,
                        getDrawingHorizontalLine: (value) => FlLine(
                          color: AppTheme.alabasterGrey,
                          strokeWidth: 1,
                        ),
                      ),
                      titlesData: FlTitlesData(
                        leftTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            interval: 5,
                            getTitlesWidget: (value, meta) => Text(
                              '${value.toInt()}',
                              style: AppTheme.bodySmall,
                            ),
                          ),
                        ),
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            getTitlesWidget: (value, meta) {
                              final months = [
                                'Ene',
                                'Feb',
                                'Mar',
                                'Abr',
                                'May',
                                'Jun',
                              ];
                              if (value.toInt() < months.length) {
                                return Text(
                                  months[value.toInt()],
                                  style: AppTheme.bodySmall,
                                );
                              }
                              return const Text('');
                            },
                          ),
                        ),
                        topTitles: AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        rightTitles: AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                      ),
                      borderData: FlBorderData(show: false),
                      minX: 0,
                      maxX: 5,
                      minY: 70,
                      maxY: 85,
                      lineBarsData: [
                        LineChartBarData(
                          spots: [
                            const FlSpot(0, 82),
                            const FlSpot(1, 80),
                            const FlSpot(2, 78.5),
                            const FlSpot(3, 77),
                            const FlSpot(4, 76),
                            const FlSpot(5, 75.2),
                          ],
                          isCurved: true,
                          color: AppTheme.orange,
                          barWidth: 3,
                          isStrokeCapRound: true,
                          dotData: FlDotData(show: true),
                          belowBarData: BarAreaData(
                            show: true,
                            color: AppTheme.orange.withValues(alpha: 0.1),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildARVRContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Experiencia AR/VR', style: AppTheme.headingLarge),
          Text(
            'Tecnología de vanguardia para tu entrenamiento',
            style: AppTheme.bodyMedium,
          ),
          const SizedBox(height: 32),

          Row(
            children: [
              Expanded(
                child: _ARVRCard(
                  title: 'Realidad Aumentada',
                  description:
                      'Visualiza datos en tiempo real mientras entrenas.',
                  icon: Icons.view_in_ar,
                  color: AppTheme.orange,
                  features: [
                    'Datos en tiempo real',
                    'Contador de reps',
                    'Guía de postura',
                  ],
                ),
              ),
              const SizedBox(width: 24),
              Expanded(
                child: _ARVRCard(
                  title: 'Realidad Virtual',
                  description: 'Sumérgete en entrenamientos inmersivos.',
                  icon: Icons.vrpano,
                  color: AppTheme.prussianBlue,
                  features: [
                    'Entornos inmersivos',
                    'Clases virtuales',
                    'Meditación VR',
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPlanContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Mi Plan', style: AppTheme.headingLarge),
          Text('Gestiona tu suscripción', style: AppTheme.bodyMedium),
          const SizedBox(height: 32),

          Container(
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: AppTheme.orange,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppTheme.black,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.workspace_premium,
                    size: 40,
                    color: AppTheme.orange,
                  ),
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Plan Pro',
                        style: AppTheme.headingMedium.copyWith(
                          color: AppTheme.black,
                        ),
                      ),
                      Text(
                        'Renovación: 15 de Febrero, 2026',
                        style: AppTheme.bodyMedium.copyWith(
                          color: AppTheme.black.withValues(alpha: 0.7),
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  '€39.99/mes',
                  style: AppTheme.headingSmall.copyWith(color: AppTheme.black),
                ),
              ],
            ),
          ),

          const SizedBox(height: 32),

          Text('Incluido en tu plan', style: AppTheme.headingSmall),
          const SizedBox(height: 16),

          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _PlanFeature(text: 'Acceso ilimitado al gimnasio'),
              _PlanFeature(text: 'Sesiones online ilimitadas'),
              _PlanFeature(text: 'Plan personalizado con IA'),
              _PlanFeature(text: 'Seguimiento digital completo'),
              _PlanFeature(text: 'Soporte prioritario'),
            ],
          ),

          const SizedBox(height: 32),

          Row(
            children: [
              ElevatedButton.icon(
                onPressed: () => Navigator.pushNamed(context, '/subscription'),
                icon: const Icon(Icons.upgrade),
                label: const Text('ACTUALIZAR A ELITE'),
              ),
              const SizedBox(width: 16),
              OutlinedButton(
                onPressed: () {},
                child: const Text('GESTIONAR FACTURACIÓN'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// Component Widgets

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: isSelected ? AppTheme.orange : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Icon(
                  icon,
                  color: isSelected
                      ? AppTheme.black
                      : AppTheme.white.withValues(alpha: 0.7),
                  size: 20,
                ),
                const SizedBox(width: 12),
                Text(
                  label,
                  style: AppTheme.bodyMedium.copyWith(
                    color: isSelected
                        ? AppTheme.black
                        : AppTheme.white.withValues(alpha: 0.9),
                    fontWeight: isSelected
                        ? FontWeight.w600
                        : FontWeight.normal,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final String change;
  final bool isPositive;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.change,
    required this.isPositive,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: AppTheme.cardDecoration,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppTheme.orange.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: AppTheme.orange, size: 22),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.green.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    change,
                    style: AppTheme.bodySmall.copyWith(
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(value, style: AppTheme.headingMedium),
            Text(label, style: AppTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}

class _UpcomingSessionCard extends StatelessWidget {
  final SessionModel session;

  const _UpcomingSessionCard({required this.session});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.alabasterGrey,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: session.isLive ? AppTheme.orange : AppTheme.prussianBlue,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              session.isLive ? Icons.live_tv : Icons.play_circle,
              color: session.isLive ? AppTheme.black : AppTheme.white,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  session.title,
                  style: AppTheme.bodyMedium.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  '${session.durationMinutes} min • ${session.instructor}',
                  style: AppTheme.bodySmall,
                ),
              ],
            ),
          ),
          if (session.isLive)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                'LIVE',
                style: AppTheme.bodySmall.copyWith(
                  color: AppTheme.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _QuickAction({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 8),
            Text(
              label,
              style: AppTheme.bodySmall.copyWith(fontWeight: FontWeight.w500),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _AchievementBadge extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final bool isLocked;

  const _AchievementBadge({
    required this.icon,
    required this.label,
    required this.color,
    this.isLocked = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isLocked
                    ? AppTheme.alabasterGrey
                    : color.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: isLocked ? Colors.grey : color,
                size: 24,
              ),
            ),
            if (isLocked)
              const Positioned.fill(
                child: Icon(Icons.lock, color: Colors.grey, size: 16),
              ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: AppTheme.bodySmall.copyWith(
            fontWeight: FontWeight.w500,
            color: isLocked ? Colors.grey : AppTheme.black,
          ),
        ),
      ],
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;

  const _FilterChip({required this.label, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      child: FilterChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (_) {},
        selectedColor: AppTheme.orange,
        checkmarkColor: AppTheme.black,
        backgroundColor: AppTheme.white,
        side: BorderSide(
          color: isSelected ? AppTheme.orange : AppTheme.alabasterGrey,
        ),
        labelStyle: AppTheme.bodySmall.copyWith(
          color: isSelected ? AppTheme.black : AppTheme.prussianBlue,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }
}

class _SessionCard extends StatelessWidget {
  final SessionModel session;

  const _SessionCard({required this.session});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      decoration: AppTheme.cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 140,
            decoration: BoxDecoration(
              color: AppTheme.prussianBlue,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(8),
                topRight: Radius.circular(8),
              ),
            ),
            child: Stack(
              children: [
                Center(
                  child: Icon(
                    Icons.play_circle_fill,
                    size: 50,
                    color: AppTheme.white.withValues(alpha: 0.8),
                  ),
                ),
                if (session.isLive)
                  Positioned(
                    top: 12,
                    left: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        'EN VIVO',
                        style: AppTheme.bodySmall.copyWith(
                          color: AppTheme.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 10,
                        ),
                      ),
                    ),
                  ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.black.withValues(alpha: 0.7),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      '${session.durationMinutes} min',
                      style: AppTheme.bodySmall.copyWith(color: AppTheme.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.orange,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        session.category,
                        style: AppTheme.bodySmall.copyWith(
                          color: AppTheme.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 10,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  session.title,
                  style: AppTheme.headingSmall.copyWith(fontSize: 18),
                ),
                const SizedBox(height: 8),
                Text(
                  session.description,
                  style: AppTheme.bodySmall,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    CircleAvatar(
                      radius: 14,
                      backgroundImage: NetworkImage(session.instructorImage),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        session.instructor,
                        style: AppTheme.bodySmall.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {},
                    child: Text(session.isLive ? 'UNIRSE' : 'RESERVAR'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TrackingCard extends StatelessWidget {
  final String title;
  final String value;
  final String change;
  final bool isPositive;
  final IconData icon;

  const _TrackingCard({
    required this.title,
    required this.value,
    required this.change,
    required this.isPositive,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: AppTheme.cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppTheme.orange, size: 28),
          const SizedBox(height: 16),
          Text(title, style: AppTheme.bodyMedium),
          const SizedBox(height: 4),
          Text(value, style: AppTheme.headingMedium),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.green.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              change,
              style: AppTheme.bodySmall.copyWith(
                color: Colors.green,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ARVRCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final List<String> features;

  const _ARVRCard({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.features,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.3), width: 2),
        boxShadow: [
          BoxShadow(
            color: AppTheme.black.withValues(alpha: 0.05),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: color == AppTheme.orange ? AppTheme.black : AppTheme.white,
              size: 32,
            ),
          ),
          const SizedBox(height: 24),
          Text(title, style: AppTheme.headingSmall),
          const SizedBox(height: 8),
          Text(description, style: AppTheme.bodyMedium),
          const SizedBox(height: 24),
          ...features.map(
            (f) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  Icon(Icons.check, color: color, size: 18),
                  const SizedBox(width: 12),
                  Text(f, style: AppTheme.bodyMedium),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: color),
              foregroundColor: color,
            ),
            child: const Text('EXPLORAR'),
          ),
        ],
      ),
    );
  }
}

class _PlanFeature extends StatelessWidget {
  final String text;

  const _PlanFeature({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppTheme.alabasterGrey),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.check_circle, color: AppTheme.orange, size: 18),
          const SizedBox(width: 8),
          Text(text, style: AppTheme.bodyMedium),
        ],
      ),
    );
  }
}
