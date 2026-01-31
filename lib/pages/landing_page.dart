import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../config/theme.dart';
import '../widgets/peak_pulse_app_bar.dart';
import '../widgets/app_drawer.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  final ScrollController _scrollController = ScrollController();
  final ValueNotifier<double> _scrollProgress = ValueNotifier<double>(0);
  final ValueNotifier<bool> _isScrolled = ValueNotifier<bool>(false);

  final GlobalKey _heroKey = GlobalKey();
  final GlobalKey _servicesKey = GlobalKey();
  final GlobalKey _arVrKey = GlobalKey();
  final GlobalKey _plansKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _scrollProgress.dispose();
    _isScrolled.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;

    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;

    // Ensure maxScroll is not zero to avoid NaN
    _scrollProgress.value = maxScroll > 0
        ? (currentScroll / maxScroll).clamp(0.0, 1.0)
        : 0.0;

    if (currentScroll > 50) {
      if (!_isScrolled.value) _isScrolled.value = true;
    } else {
      if (_isScrolled.value) _isScrolled.value = false;
    }
  }

  void _scrollToSection(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  void _handleNavTap(String route) {
    switch (route) {
      case '/':
        _scrollToSection(_heroKey);
        break;
      case '/services':
        _scrollToSection(_servicesKey);
        break;
      case '/subscription':
        _scrollToSection(_plansKey);
        break;
      case '/ar-vr':
        _scrollToSection(_arVrKey);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight + 2),
        child: ValueListenableBuilder<bool>(
          valueListenable: _isScrolled,
          builder: (context, isScrolled, child) {
            return ValueListenableBuilder<double>(
              valueListenable: _scrollProgress,
              builder: (context, progress, child) {
                return PeakPulseAppBar(
                  isTransparent: !isScrolled,
                  scrollProgress: progress,
                  onNavTap: _handleNavTap,
                  activeRoute: '/',
                );
              },
            );
          },
        ),
      ),
      drawer: const AppDrawer(),
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          SliverToBoxAdapter(
            child: RepaintBoundary(child: _buildHeroSection(key: _heroKey)),
          ),
          SliverToBoxAdapter(
            child: RepaintBoundary(
              child: _buildBrandsBar().animate().fadeIn(delay: 200.ms),
            ),
          ),
          ..._buildServicesSlivers(key: _servicesKey),
          SliverToBoxAdapter(
            child: RepaintBoundary(
              child: _buildAboutSection().animate().fadeIn(delay: 300.ms),
            ),
          ),
          SliverToBoxAdapter(
            child: RepaintBoundary(
              child: _buildArVrSection(
                key: _arVrKey,
              ).animate().fadeIn(delay: 300.ms),
            ),
          ),
          SliverToBoxAdapter(
            child: RepaintBoundary(
              child: _buildPlansSection(
                key: _plansKey,
              ).animate().fadeIn(delay: 300.ms),
            ),
          ),
          SliverToBoxAdapter(
            child: RepaintBoundary(
              child: _buildTestimonialsSection().animate().fadeIn(
                delay: 300.ms,
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: RepaintBoundary(
              child: _buildFaqSection().animate().fadeIn(delay: 300.ms),
            ),
          ),
          SliverToBoxAdapter(
            child: RepaintBoundary(
              child: _buildStatsSection().animate().fadeIn(delay: 300.ms),
            ),
          ),
          SliverToBoxAdapter(
            child: RepaintBoundary(
              child: _buildCTASection().animate().fadeIn(delay: 300.ms),
            ),
          ),
          SliverToBoxAdapter(
            child: RepaintBoundary(
              child: _buildNewsletterSection().animate().fadeIn(delay: 300.ms),
            ),
          ),
          SliverToBoxAdapter(child: _buildFooter()),
        ],
      ),
    );
  }

  Widget _buildHeroSection({Key? key}) {
    return Container(
      key: key,
      child: Builder(
        builder: (context) {
          final screenWidth = MediaQuery.of(context).size.width;
          final screenHeight = MediaQuery.of(context).size.height;
          final isMobile = screenWidth < 600;
          final isTablet = screenWidth >= 600 && screenWidth < 1200;

          return SizedBox(
            height: screenHeight,
            child: Stack(
              fit: StackFit.expand,
              children: [
                // Background Image with Parallax and shading integrated
                _ParallaxBackground(scrollController: _scrollController),
                // Content
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: isMobile ? 24 : (isTablet ? 60 : 120),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.orange,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          'EL FUTURO DEL FITNESS',
                          style: AppTheme.buttonText.copyWith(
                            color: AppTheme.black,
                            fontSize: isMobile ? 12 : 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ).animate().fadeIn(duration: 600.ms).slideX(begin: -0.2),
                      const SizedBox(height: 24),
                      Text(
                        'REDEFINE\nTUS LÍMITES',
                        style: AppTheme.headingXL.copyWith(
                          color: AppTheme.white,
                          fontSize: isMobile ? 48 : (isTablet ? 80 : 110),
                          height: 0.9,
                        ),
                      ).animate().fadeIn(delay: 200.ms, duration: 600.ms),
                      const SizedBox(height: 32),
                      SizedBox(
                        width: isMobile
                            ? double.infinity
                            : (isTablet ? 500 : 600),
                        child: Text(
                          'Experimenta la revolución del entrenamiento con tecnología AR/VR, seguimiento biométrico y la mejor comunidad fitness.',
                          style: AppTheme.bodyLarge.copyWith(
                            color: AppTheme.white.withValues(alpha: 0.9),
                            fontSize: isMobile ? 16 : 20,
                          ),
                        ),
                      ).animate().fadeIn(delay: 400.ms, duration: 600.ms),
                      const SizedBox(height: 48),
                      Row(
                            children: [
                              ElevatedButton(
                                onPressed: () =>
                                    Navigator.pushNamed(context, '/auth'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppTheme.orange,
                                  padding: EdgeInsets.symmetric(
                                    horizontal: isMobile ? 32 : 48,
                                    vertical: isMobile ? 20 : 28,
                                  ),
                                ),
                                child: const Text('EMPEZAR AHORA'),
                              ),
                              const SizedBox(width: 16),
                              if (!isMobile)
                                OutlinedButton(
                                  onPressed: () =>
                                      Navigator.pushNamed(context, '/services'),
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: AppTheme.white,
                                    side: const BorderSide(
                                      color: AppTheme.white,
                                      width: 2,
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 40,
                                      vertical: 28,
                                    ),
                                  ),
                                  child: const Text('VER SERVICIOS'),
                                ),
                            ],
                          )
                          .animate()
                          .fadeIn(delay: 600.ms, duration: 600.ms)
                          .slideY(begin: 0.2),
                    ],
                  ),
                ),
                // Scroll Indicator
                Positioned(
                  bottom: 40,
                  left: 0,
                  right: 0,
                  child: Column(
                    children: [
                      Text(
                        'SCROLL',
                        style: AppTheme.bodySmall.copyWith(
                          color: AppTheme.white.withValues(alpha: 0.5),
                          letterSpacing: 4,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                            width: 2,
                            height: 40,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  AppTheme.orange,
                                  AppTheme.orange.withValues(alpha: 0),
                                ],
                              ),
                            ),
                          )
                          .animate(onPlay: (controller) => controller.repeat())
                          .shimmer(duration: 1500.ms, color: AppTheme.white),
                    ],
                  ).animate().fadeIn(delay: 1000.ms),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildBrandsBar() {
    final isMobile = MediaQuery.of(context).size.width < 600;

    return Container(
      padding: EdgeInsets.symmetric(vertical: isMobile ? 32 : 60),
      color: AppTheme.white,
      child: Column(
        children: [
          Text(
            'LO MEJOR DEL FITNESS',
            style: AppTheme.headingSmall.copyWith(
              letterSpacing: 3,
              color: AppTheme.prussianBlue,
              fontSize: isMobile ? 12 : 16,
            ),
          ),
          const SizedBox(height: 32),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: isMobile ? 30 : 60,
            runSpacing: 20,
            children: [
              _BrandLogo(name: 'HAMMER\nSTRENGTH'),
              _BrandLogo(name: 'ELEIKO'),
              _BrandLogo(name: 'TECHNOGYM'),
              _BrandLogo(name: 'LIFE\nFITNESS'),
            ],
          ),
        ],
      ),
    );
  }

  List<Widget> _buildServicesSlivers({Key? key}) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;
    final isTablet = screenWidth >= 600 && screenWidth < 1200;

    final services = [
      {
        'icon': Icons.fitness_center,
        'title': 'ENTRENAMIENTO',
        'description':
            'Equipamiento de última generación con más de 150 máquinas y zona de peso libre.',
      },
      {
        'icon': Icons.video_camera_front,
        'title': 'CLASES ONLINE',
        'description':
            'Accede a clases en directo y grabadas desde cualquier lugar, 24/7.',
      },
      {
        'icon': Icons.psychology,
        'title': 'PLANES IA',
        'description':
            'Inteligencia artificial que adapta tu rutina según tu progreso y objetivos.',
      },
      {
        'icon': Icons.view_in_ar,
        'title': 'TECNOLOGÍA AR/VR',
        'description':
            'Experiencias inmersivas y datos en tiempo real durante tu entrenamiento.',
      },
    ];

    return [
      SliverPadding(
        key: key,
        padding: EdgeInsets.only(
          top: 80,
          left: isMobile ? 24 : (isTablet ? 60 : 120),
          right: isMobile ? 24 : (isTablet ? 60 : 120),
        ),
        sliver: SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(width: 6, height: 40, color: AppTheme.orange),
                  const SizedBox(width: 16),
                  Text(
                    'NUESTROS SERVICIOS',
                    style: AppTheme.headingLarge.copyWith(
                      fontSize: isMobile ? 32 : 48,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                'Todo lo que necesitas para alcanzar tus objetivos fitness',
                style: AppTheme.bodyLarge.copyWith(
                  fontSize: isMobile ? 16 : 18,
                ),
              ),
            ],
          ),
        ),
      ),
      SliverPadding(
        padding: EdgeInsets.only(
          top: 48,
          bottom: 80,
          left: isMobile ? 24 : (isTablet ? 60 : 120),
          right: isMobile ? 24 : (isTablet ? 60 : 120),
        ),
        sliver: SliverGrid(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: isMobile ? 1 : (isTablet ? 2 : 4),
            childAspectRatio: isMobile ? 1.5 : (isTablet ? 1.2 : 0.85),
            mainAxisSpacing: 32,
            crossAxisSpacing: 32,
          ),
          delegate: SliverChildBuilderDelegate((context, index) {
            final s = services[index];
            return _ServiceCard(
                  icon: s['icon'] as IconData,
                  title: s['title'] as String,
                  description: s['description'] as String,
                )
                .animate()
                .fadeIn(delay: (300 + (index * 100)).ms)
                .slideY(begin: 0.1);
          }, childCount: services.length),
        ),
      ),
    ];
  }

  Widget _buildAboutSection() {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 900;

    Widget content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          color: AppTheme.orange,
          child: Text(
            'SOBRE NOSOTROS',
            style: AppTheme.bodySmall.copyWith(
              color: AppTheme.black,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'EL GIMNASIO DEL\nFUTURO, HOY',
          style: AppTheme.headingLarge.copyWith(fontSize: isMobile ? 36 : 48),
        ),
        const SizedBox(height: 24),
        Text(
          'En PeakPulse combinamos la experiencia tradicional del fitness '
          'con la tecnología más avanzada. Nuestro objetivo es motivarte, '
          'guiarte y ayudarte a alcanzar tu mejor versión.',
          style: AppTheme.bodyLarge,
        ),
        const SizedBox(height: 24),
        _AboutFeature(text: 'Seguimiento digital de tu progreso'),
        _AboutFeature(text: 'Entrenadores certificados'),
        _AboutFeature(text: 'Tecnología AR/VR innovadora'),
        _AboutFeature(text: 'Planes personalizados con IA'),
        const SizedBox(height: 32),
        ElevatedButton(
          onPressed: () => Navigator.pushNamed(context, '/services'),
          child: const Text('CONOCE MÁS'),
        ),
      ],
    );

    Widget image = Container(
      height: isMobile ? 300 : 500,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        image: const DecorationImage(
          image: NetworkImage(
            'https://images.unsplash.com/photo-1571019614242-c5c5dee9f50b?w=800&q=80',
          ),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            bottom: isMobile ? 10 : -10,
            right: isMobile ? 10 : -10,
            child: Container(
              padding: const EdgeInsets.all(24),
              color: AppTheme.orange,
              child: Column(
                children: [
                  Text(
                    '15+',
                    style: AppTheme.headingLarge.copyWith(
                      color: AppTheme.black,
                      fontSize: 32,
                    ),
                  ),
                  Text(
                    'AÑOS DE\nEXPERIENCIA',
                    style: AppTheme.bodySmall.copyWith(
                      color: AppTheme.black,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );

    return Container(
      padding: EdgeInsets.symmetric(
        vertical: 100,
        horizontal: isMobile ? 24 : 120,
      ),
      decoration: BoxDecoration(
        color: AppTheme.white,
        image: DecorationImage(
          image: const NetworkImage(
            'https://www.transparenttextures.com/patterns/cubes.png',
          ),
          opacity: 0.05,
          repeat: ImageRepeat.repeat,
        ),
      ),
      child: isMobile
          ? Column(children: [image, const SizedBox(height: 60), content])
          : Row(
              children: [
                Expanded(child: image),
                const SizedBox(width: 80),
                Expanded(child: content),
              ],
            ),
    );
  }

  Widget _buildPlansSection({Key? key}) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 1100;

    return Container(
      key: key,
      padding: EdgeInsets.symmetric(
        vertical: 80,
        horizontal: isMobile ? 24 : 120,
      ),
      color: AppTheme.prussianBlue,
      child: Column(
        children: [
          Row(
            children: [
              Container(width: 6, height: 40, color: AppTheme.orange),
              const SizedBox(width: 16),
              Text(
                'PLANES Y PRECIOS',
                style: AppTheme.headingLarge.copyWith(
                  color: AppTheme.white,
                  fontSize: isMobile ? 32 : 48,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'Elige el plan que mejor se adapte a tus objetivos',
            style: AppTheme.bodyLarge.copyWith(color: AppTheme.alabasterGrey),
          ),
          const SizedBox(height: 48),
          if (isMobile)
            Column(
              children: [
                _PlanCard(
                  name: 'BÁSICO',
                  price: '19.99',
                  features: [
                    'Acceso al gimnasio',
                    'App móvil',
                    'Seguimiento básico',
                    'Clases grupales',
                  ],
                  isPopular: false,
                ),
                const SizedBox(height: 24),
                _PlanCard(
                  name: 'PRO',
                  price: '39.99',
                  features: [
                    'Todo lo del Plan Básico',
                    'Sesiones online ilimitadas',
                    'Plan personalizado IA',
                    'Soporte prioritario',
                  ],
                  isPopular: true,
                ),
                const SizedBox(height: 24),
                _PlanCard(
                  name: 'ELITE',
                  price: '79.99',
                  features: [
                    'Todo lo del Plan Pro',
                    'Experiencia AR/VR completa',
                    'Entrenador personal virtual',
                    'Acceso VIP 24/7',
                  ],
                  isPopular: false,
                ),
              ],
            )
          else
            Row(
              children: [
                Expanded(
                  child: _PlanCard(
                    name: 'BÁSICO',
                    price: '19.99',
                    features: [
                      'Acceso al gimnasio',
                      'App móvil',
                      'Seguimiento básico',
                      'Clases grupales',
                    ],
                    isPopular: false,
                  ),
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: _PlanCard(
                    name: 'PRO',
                    price: '39.99',
                    features: [
                      'Todo lo del Plan Básico',
                      'Sesiones online ilimitadas',
                      'Plan personalizado IA',
                      'Soporte prioritario',
                    ],
                    isPopular: true,
                  ),
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: _PlanCard(
                    name: 'ELITE',
                    price: '79.99',
                    features: [
                      'Todo lo del Plan Pro',
                      'Experiencia AR/VR completa',
                      'Entrenador personal virtual',
                      'Acceso VIP 24/7',
                    ],
                    isPopular: false,
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildArVrSection({Key? key}) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 900;

    return Container(
      key: key,
      padding: EdgeInsets.symmetric(
        vertical: 100,
        horizontal: isMobile ? 24 : 120,
      ),
      color: AppTheme.black,
      child: isMobile
          ? Column(
              children: [
                _buildArVrContent(isMobile),
                const SizedBox(height: 60),
                _buildArVrImage(),
              ],
            )
          : Row(
              children: [
                Expanded(child: _buildArVrContent(isMobile)),
                const SizedBox(width: 80),
                Expanded(child: _buildArVrImage()),
              ],
            ),
    );
  }

  Widget _buildArVrContent(bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          color: AppTheme.orange,
          child: Text(
            'TECNOLOGÍA INMERSIVA',
            style: AppTheme.buttonText.copyWith(
              color: AppTheme.black,
              fontSize: 10,
            ),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'ENTRENA EN EL METAVERSO',
          style: AppTheme.headingLarge.copyWith(
            color: AppTheme.white,
            fontSize: isMobile ? 32 : 48,
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'Combina el mundo real con el virtual. Visualiza tus métricas en tiempo real y compite con otros usuarios en entornos AR.',
          style: AppTheme.bodyLarge.copyWith(color: AppTheme.alabasterGrey),
        ),
        const SizedBox(height: 40),
        const _ARFeature(
          icon: Icons.auto_graph,
          text: 'Métricas Biométricas en Tiempo Real',
        ),
        const _ARFeature(
          icon: Icons.groups,
          text: 'Entrenamientos Multijugador',
        ),
        const _ARFeature(
          icon: Icons.travel_explore,
          text: 'Entornos de Entrenamiento Globales',
        ),
      ],
    );
  }

  Widget _buildArVrImage() {
    final screenHeight = MediaQuery.of(context).size.height;
    return Container(
      height: screenHeight * 0.5, // Responsive height
      constraints: const BoxConstraints(minHeight: 300, maxHeight: 500),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: const DecorationImage(
          image: NetworkImage(
            'https://images.unsplash.com/photo-1622979135225-d2ba269cf1ac?w=800&q=60',
          ),
          fit: BoxFit.cover,
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.orange.withValues(alpha: 0.2),
            blurRadius: 30,
            spreadRadius: 5,
          ),
        ],
      ),
    );
  }

  Widget _buildTestimonialsSection() {
    final isMobile = MediaQuery.of(context).size.width < 800;

    final testimonials = [
      {
        'name': 'Carlos Ruiz',
        'role': 'Maratonista',
        'quote':
            'PeakPulse cambió mi forma de ver el cardio. La tecnología AR hace que correr 10km se sienta como un juego.',
        'image': 'https://i.pravatar.cc/150?u=carlos',
      },
      {
        'name': 'Elena G.',
        'role': 'CrossFit Enthusiast',
        'quote':
            'Los planes de IA son increíblemente precisos. He superado mis récords personales en solo 3 meses.',
        'image': 'https://i.pravatar.cc/150?u=elena',
      },
      {
        'name': 'Marco V.',
        'role': 'Empresario',
        'quote':
            'Poder entrenar con clases en directo 24/7 es perfecto para mi horario. La comunidad es súper motivadora.',
        'image': 'https://i.pravatar.cc/150?u=marco',
      },
    ];

    return Container(
      padding: EdgeInsets.symmetric(
        vertical: 100,
        horizontal: isMobile ? 24 : 120,
      ),
      color: AppTheme.alabasterGrey,
      child: Column(
        children: [
          Text(
            'LO QUE DICEN NUESTROS SOCIOS',
            style: AppTheme.headingSmall.copyWith(
              color: AppTheme.orange,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 16),
          Text('HISTORIAS DE ÉXITO', style: AppTheme.headingLarge),
          const SizedBox(height: 60),
          isMobile
              ? Column(
                  children: testimonials
                      .map((t) => _TestimonialCard(data: t))
                      .toList(),
                )
              : Row(
                  children: testimonials
                      .map((t) => Expanded(child: _TestimonialCard(data: t)))
                      .toList(),
                ),
        ],
      ),
    );
  }

  Widget _buildFaqSection() {
    final isMobile = MediaQuery.of(context).size.width < 800;

    return Container(
      padding: EdgeInsets.symmetric(
        vertical: 100,
        horizontal: isMobile ? 24 : 120,
      ),
      color: AppTheme.white,
      child: Column(
        children: [
          Text('PREGUNTAS FRECUENTES', style: AppTheme.headingLarge),
          const SizedBox(height: 60),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Column(
              children: [
                _FaqItem(
                  question: '¿Necesito mi propio equipo de AR/VR?',
                  answer:
                      'No es necesario. El gimnasio está equipado con gafas de última generación. También puedes usar nuestra app en tu móvil para experiencias AR básicas.',
                ),
                _FaqItem(
                  question: '¿Puedo cancelar mi plan en cualquier momento?',
                  answer:
                      'Sí, todos nuestros planes mensuales no tienen permanencia. Puedes cancelar desde tu dashboard con un solo clic.',
                ),
                _FaqItem(
                  question: '¿Los planes IA funcionan para principiantes?',
                  answer:
                      '¡Absolutamente! La IA se ajusta a tu nivel actual, aumentando la intensidad de forma segura conforme progresas.',
                ),
                _FaqItem(
                  question: '¿Hay entrenadores reales disponibles?',
                  answer:
                      'Sí, contamos con un equipo de coaches certificados que supervisan los entrenamientos y están disponibles para sesiones personalizadas.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNewsletterSection() {
    final isMobile = MediaQuery.of(context).size.width < 800;

    return Container(
      padding: EdgeInsets.symmetric(
        vertical: 80,
        horizontal: isMobile ? 24 : 120,
      ),
      color: AppTheme.prussianBlue,
      child: Container(
        padding: const EdgeInsets.all(48),
        decoration: BoxDecoration(
          color: AppTheme.black.withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppTheme.orange.withValues(alpha: 0.2)),
        ),
        child: isMobile
            ? Column(
                children: [
                  _newsletterContent(),
                  const SizedBox(height: 32),
                  _newsletterForm(),
                ],
              )
            : Row(
                children: [
                  Expanded(child: _newsletterContent()),
                  const SizedBox(width: 60),
                  Expanded(child: _newsletterForm()),
                ],
              ),
      ),
    );
  }

  Widget _newsletterContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'SÉ EL PRIMERO EN SABER',
          style: AppTheme.headingSmall.copyWith(color: AppTheme.orange),
        ),
        const SizedBox(height: 12),
        Text(
          'Suscríbete para recibir consejos exclusivos y ofertas especiales.',
          style: AppTheme.headingMedium.copyWith(color: AppTheme.white),
        ),
      ],
    );
  }

  Widget _newsletterForm() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            style: const TextStyle(color: AppTheme.white),
            decoration: InputDecoration(
              hintText: 'Tu email',
              hintStyle: TextStyle(
                color: AppTheme.white.withValues(alpha: 0.5),
              ),
              filled: true,
              fillColor: AppTheme.white.withValues(alpha: 0.05),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 16,
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        ElevatedButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('¡Gracias por suscribirte! Revisa tu email.'),
                backgroundColor: AppTheme.orange,
              ),
            );
          },
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
          ),
          child: const Text('UNIRSE'),
        ),
      ],
    );
  }

  Widget _buildStatsSection() {
    final isMobile = MediaQuery.of(context).size.width < 800;

    return Container(
      padding: EdgeInsets.symmetric(
        vertical: 100,
        horizontal: isMobile ? 24 : 120,
      ),
      decoration: BoxDecoration(
        color: AppTheme.white,
        border: Border(
          top: BorderSide(color: AppTheme.black.withValues(alpha: 0.05)),
          bottom: BorderSide(color: AppTheme.black.withValues(alpha: 0.05)),
        ),
      ),
      child: isMobile
          ? Column(
              children: [
                const _StatItem(value: '10K+', label: 'MIEMBROS ACTIVOS'),
                const SizedBox(height: 48),
                const _StatItem(value: '150+', label: 'MÁQUINAS TOP'),
                const SizedBox(height: 48),
                const _StatItem(value: '50+', label: 'COACHES ELITE'),
              ],
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                const _StatItem(value: '10K+', label: 'MIEMBROS ACTIVOS'),
                const _StatItem(value: '150+', label: 'MÁQUINAS TOP'),
                const _StatItem(value: '50+', label: 'COACHES ELITE'),
              ],
            ),
    );
  }

  Widget _buildCTASection() {
    return Container(
      height: 600,
      decoration: const BoxDecoration(
        color: AppTheme.black,
        image: DecorationImage(
          image: NetworkImage(
            'https://images.unsplash.com/photo-1534438327276-14e5300c3a48?w=1600&q=80',
          ),
          fit: BoxFit.cover,
          opacity: 0.4,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppTheme.black.withValues(alpha: 0.8),
              AppTheme.black.withValues(alpha: 0.4),
              AppTheme.black,
            ],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '¿ESTÁS LISTO PARA EL CAMBIO?',
              style: AppTheme.headingLarge.copyWith(
                color: AppTheme.white,
                fontSize: 48,
              ),
              textAlign: TextAlign.center,
            ).animate().fadeIn().scale(),
            const SizedBox(height: 24),
            Text(
              'Únete hoy y obtén un 20% de descuento en tu primer mes.',
              style: AppTheme.bodyLarge.copyWith(color: AppTheme.white),
            ),
            const SizedBox(height: 48),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/auth'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.orange,
                padding: const EdgeInsets.symmetric(
                  horizontal: 48,
                  vertical: 24,
                ),
              ),
              child: const Text('REGÍSTRATE AHORA'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFooter() {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 800;

    return Container(
      padding: EdgeInsets.symmetric(
        vertical: 80,
        horizontal: isMobile ? 24 : 120,
      ),
      color: AppTheme.black,
      child: Column(
        children: [
          if (isMobile)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset('assets/images/logo_new.png', height: 40),
                const SizedBox(height: 32),
                _footerLinkColumn('ENLACES', ['Inicio', 'Servicios', 'Planes']),
                const SizedBox(height: 32),
                _footerLinkColumn('LEGAL', ['Privacidad', 'Términos']),
              ],
            )
          else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 3, child: _footerBrandSection()),
                const SizedBox(width: 80),
                Expanded(flex: 7, child: _footerLinksGrid(false)),
              ],
            ),
          const SizedBox(height: 80),
          const Divider(color: Colors.white12),
          const SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '© 2026 PeakPulse. Todos los derechos reservados.',
                style: AppTheme.bodySmall.copyWith(color: Colors.white38),
              ),
              if (!isMobile)
                Row(
                  children: [
                    _footerSmallLink('Privacidad', '/privacy'),
                    const SizedBox(width: 24),
                    _footerSmallLink('Términos', '/terms'),
                    const SizedBox(width: 24),
                    _footerSmallLink('Cookies', '/cookies'),
                  ],
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _footerBrandSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image.asset(
          'assets/images/logo_new.png',
          height: 40,
          fit: BoxFit.contain,
        ),
        const SizedBox(height: 24),
        Text(
          'Elevando el potencial humano a través de la tecnología y el fitness extremo.',
          style: AppTheme.bodyMedium.copyWith(color: Colors.white60),
        ),
        const SizedBox(height: 32),
        const Row(
          children: [
            _SocialIcon(icon: Icons.facebook),
            _SocialIcon(icon: Icons.camera_alt),
            _SocialIcon(icon: Icons.movie),
          ],
        ),
      ],
    );
  }

  Widget _footerLinksGrid(bool isMobile) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: isMobile
          ? MainAxisAlignment.spaceBetween
          : MainAxisAlignment.end,
      children: [
        _footerLinkColumn('COMPAÑÍA', [
          'Sobre nosotros',
          'Carreras',
          'Blog',
          'Contactar',
        ]),
        SizedBox(width: isMobile ? 20 : 60),
        _footerLinkColumn('SERVICIOS', [
          'Gimnasio',
          'AR/VR Training',
          'Planes IA',
          'App Móvil',
        ]),
        SizedBox(width: isMobile ? 20 : 60),
        _footerLinkColumn('SOPORTE', [
          'Ayuda',
          'FAQs',
          'Suscripciones',
          'Ubicaciones',
        ]),
      ],
    );
  }

  Widget _footerLinkColumn(String title, List<String> links) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTheme.bodySmall.copyWith(
            color: AppTheme.white,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 24),
        ...links.map(
          (link) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: InkWell(
              onTap: () {},
              child: Text(
                link,
                style: AppTheme.bodyMedium.copyWith(color: Colors.white60),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _footerSmallLink(String text, String route) {
    return InkWell(
      onTap: () => Navigator.pushNamed(context, route),
      child: Text(
        text,
        style: AppTheme.bodySmall.copyWith(color: Colors.white38),
      ),
    );
  }
}

// Component Widgets

class _ParallaxBackground extends StatelessWidget {
  final ScrollController scrollController;

  const _ParallaxBackground({required this.scrollController});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: scrollController,
      builder: (context, child) {
        final parallaxOffset = scrollController.hasClients
            ? scrollController.offset * 0.5
            : 0.0;

        return Stack(
          fit: StackFit.expand,
          children: [
            Transform.scale(
              scale: 1.2,
              child: Transform.translate(
                offset: Offset(0, parallaxOffset * -0.5),
                child: Image.network(
                  'https://images.unsplash.com/photo-1540497077202-7c8a3999166f?w=1200&q=80',
                  fit: BoxFit.cover,
                  alignment: Alignment.topCenter,
                  cacheWidth: 1200,
                  errorBuilder: (context, error, stackTrace) =>
                      Container(color: AppTheme.black),
                ),
              ),
            ),
            // Integrated Gradient that moves with parallax enough to look synced
            // but stays grounded for text readability
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppTheme.black.withValues(alpha: 0.8),
                    AppTheme.black.withValues(alpha: 0.2),
                    AppTheme.black.withValues(alpha: 0.9),
                  ],
                  stops: const [0.0, 0.4, 1.0],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _BrandLogo extends StatelessWidget {
  final String name;

  const _BrandLogo({required this.name});

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: Text(
        name,
        style: AppTheme.headingSmall.copyWith(
          color: AppTheme.prussianBlue.withValues(alpha: 0.4),
          letterSpacing: 2,
          fontSize: 14,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _ServiceCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppTheme.black.withValues(alpha: 0.04),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
        border: Border.all(
          color: AppTheme.black.withValues(alpha: 0.03),
          width: 1,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.orange.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppTheme.orange, size: 28),
          ),
          const SizedBox(height: 20),
          Text(
            title,
            style: AppTheme.headingSmall.copyWith(
              fontSize: 18,
              color: AppTheme.black,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.5,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          Text(
            description,
            style: AppTheme.bodySmall.copyWith(
              color: AppTheme.black.withValues(alpha: 0.6),
              height: 1.4,
              fontSize: 13,
            ),
            textAlign: TextAlign.center,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _AboutFeature extends StatelessWidget {
  final String text;

  const _AboutFeature({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: AppTheme.orange, size: 20),
          const SizedBox(width: 12),
          Text(text, style: AppTheme.bodyMedium),
        ],
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  final String name;
  final String price;
  final List<String> features;
  final bool isPopular;

  const _PlanCard({
    required this.name,
    required this.price,
    required this.features,
    required this.isPopular,
  });

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: Container(
        padding: const EdgeInsets.all(40),
        decoration: BoxDecoration(
          color: isPopular ? AppTheme.white : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isPopular
                ? AppTheme.orange
                : AppTheme.white.withValues(alpha: 0.2),
            width: isPopular ? 2 : 1,
          ),
          boxShadow: isPopular
              ? [
                  BoxShadow(
                    color: AppTheme.orange.withValues(alpha: 0.2),
                    blurRadius: 30,
                    offset: const Offset(0, 10),
                  ),
                ]
              : [],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isPopular)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 6,
                ),
                margin: const EdgeInsets.only(bottom: 24),
                decoration: BoxDecoration(
                  color: AppTheme.orange,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'MÁS POPULAR',
                  style: AppTheme.buttonText.copyWith(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.black,
                  ),
                ),
              ),
            Text(
              name,
              style: AppTheme.headingMedium.copyWith(
                color: isPopular ? AppTheme.black : AppTheme.white,
                fontSize: 24,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  '€',
                  style: AppTheme.headingSmall.copyWith(
                    color: isPopular ? AppTheme.black : AppTheme.white,
                    fontSize: 24,
                  ),
                ),
                Text(
                  price,
                  style: AppTheme.headingXL.copyWith(
                    color: isPopular ? AppTheme.black : AppTheme.white,
                    fontSize: 56,
                  ),
                ),
                Text(
                  '/mes',
                  style: AppTheme.bodySmall.copyWith(
                    color: isPopular
                        ? AppTheme.black.withValues(alpha: 0.6)
                        : AppTheme.alabasterGrey,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            Divider(
              color: isPopular
                  ? AppTheme.black.withValues(alpha: 0.1)
                  : AppTheme.white.withValues(alpha: 0.1),
            ),
            const SizedBox(height: 32),
            ...features.map(
              (f) => Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Row(
                  children: [
                    Icon(Icons.check_circle, color: AppTheme.orange, size: 20),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        f,
                        style: AppTheme.bodyMedium.copyWith(
                          color: isPopular
                              ? AppTheme.black
                              : AppTheme.white.withValues(alpha: 0.9),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: isPopular ? AppTheme.black : AppTheme.orange,
                  foregroundColor: isPopular ? AppTheme.white : AppTheme.black,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('ELEGIR ESTE PLAN'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ARFeature extends StatelessWidget {
  final IconData icon;
  final String text;

  const _ARFeature({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: AppTheme.orange, size: 20),
          const SizedBox(width: 12),
          Text(
            text,
            style: AppTheme.bodyMedium.copyWith(color: AppTheme.alabasterGrey),
          ),
        ],
      ),
    );
  }
}

class _TestimonialCard extends StatelessWidget {
  final Map<String, dynamic> data;

  const _TestimonialCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppTheme.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.format_quote,
            color: AppTheme.orange.withValues(alpha: 0.2),
            size: 40,
          ),
          const SizedBox(height: 8),
          Text(
            '"${data['quote']}"',
            style: AppTheme.bodyMedium.copyWith(
              fontStyle: FontStyle.italic,
              color: AppTheme.black.withValues(alpha: 0.8),
              fontSize: 16,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 32),
          Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundImage: NetworkImage(data['image']),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data['name'],
                    style: AppTheme.bodyMedium.copyWith(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                  Text(
                    data['role'],
                    style: AppTheme.bodySmall.copyWith(
                      color: AppTheme.orange,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FaqItem extends StatefulWidget {
  final String question;
  final String answer;

  const _FaqItem({required this.question, required this.answer});

  @override
  State<_FaqItem> createState() => _FaqItemState();
}

class _FaqItemState extends State<_FaqItem> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: AppTheme.white,
        border: Border.all(
          color: _isExpanded
              ? AppTheme.orange.withValues(alpha: 0.3)
              : AppTheme.alabasterGrey,
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: _isExpanded
            ? [
                BoxShadow(
                  color: AppTheme.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ]
            : [],
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          title: Text(
            widget.question,
            style: AppTheme.bodyLarge.copyWith(
              fontWeight: FontWeight.bold,
              color: _isExpanded ? AppTheme.orange : AppTheme.black,
            ),
          ),
          onExpansionChanged: (expanded) =>
              setState(() => _isExpanded = expanded),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Text(widget.answer, style: AppTheme.bodyMedium),
            ),
          ],
        ),
      ),
    );
  }
}

class _SocialIcon extends StatelessWidget {
  final IconData icon;

  const _SocialIcon({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 16),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppTheme.white.withValues(alpha: 0.05),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: AppTheme.white, size: 20),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;

  const _StatItem({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: AppTheme.headingLarge.copyWith(
            color: AppTheme.black,
            fontSize: 32,
          ),
        ),
        Text(
          label,
          style: AppTheme.bodySmall.copyWith(
            color: AppTheme.black.withValues(alpha: 0.8),
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
      ],
    );
  }
}
