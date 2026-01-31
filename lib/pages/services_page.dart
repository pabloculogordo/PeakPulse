import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../config/theme.dart';
import '../widgets/app_drawer.dart';
import 'package:google_fonts/google_fonts.dart';

class ServicesPage extends StatefulWidget {
  const ServicesPage({super.key});

  @override
  State<ServicesPage> createState() => _ServicesPageState();
}

class _ServicesPageState extends State<ServicesPage> {
  final ScrollController _scrollController = ScrollController();
  bool _scrolled = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      if (_scrollController.offset > 50 && !_scrolled) {
        setState(() => _scrolled = true);
      } else if (_scrollController.offset <= 50 && _scrolled) {
        setState(() => _scrolled = false);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.black,
      drawer: const AppDrawer(),
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          SliverAppBar(
            backgroundColor: _scrolled
                ? AppTheme.black.withValues(alpha: 0.9)
                : Colors.transparent,
            elevation: 0,
            floating: true,
            pinned: true,
            centerTitle: true,
            leading: IconButton(
              icon: const Icon(Icons.menu, color: AppTheme.white, size: 28),
              onPressed: () => Scaffold.of(context).openDrawer(),
            ),
            title: Image.asset(
              'assets/images/logo_new.png',
              height: 40,
              fit: BoxFit.contain,
            ),
            actions: const [
              SizedBox(width: 48), // Balance for centering
            ],
          ),
          SliverToBoxAdapter(child: _buildIntroSection()),
          _buildServicesList(),
          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
    );
  }

  Widget _buildIntroSection() {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          Text(
            'LLEVA TU\nENTRENAMIENTO\nAL SIGUIENTE NIVEL',
            style: AppTheme.headingXL.copyWith(
              color: AppTheme.white,
              fontSize: 64,
              height: 0.9,
            ),
          ).animate().fadeIn(duration: 800.ms).slideY(begin: 0.2),
          const SizedBox(height: 32),
          Container(width: 100, height: 4, color: AppTheme.orange)
              .animate()
              .fadeIn(delay: 400.ms)
              .scaleX(alignment: Alignment.centerLeft),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildServicesList() {
    final services = [
      _ServiceItem(
        num: '01',
        title: 'ENTRENAMIENTO\nPERSONAL',
        desc:
            'Diseño de programas a medida con entrenadores de élite. Análisis biomecánico incluido.',
        image:
            'https://images.unsplash.com/photo-1571019614242-c5c5dee9f50b?w=800',
        isLarge: true,
      ),
      _ServiceItem(
        num: '02',
        title: 'CLASES\nGRUPALES',
        desc:
            'HIIT, Yoga, Boxing y más. Energía colectiva para empujar tus límites.',
        image:
            'https://images.unsplash.com/photo-1518611012118-696072aa579a?w=800',
        isLarge: false,
      ),
      _ServiceItem(
        num: '03',
        title: 'NUTRICIÓN\nDEPORTIVA',
        desc:
            'Planes alimenticios sincronizados con tu ciclo de entrenamiento.',
        image:
            'https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=800',
        isLarge: false,
      ),
      _ServiceItem(
        num: '04',
        title: 'RECUPERACIÓN\n& SPA',
        desc:
            'Crioterapia, sauna y masajes para una regeneración muscular óptima.',
        image:
            'https://images.unsplash.com/photo-1544161515-4ab6ce6db874?w=800',
        isLarge: true,
      ),
    ];

    return SliverList(
      delegate: SliverChildBuilderDelegate((context, index) {
        final service = services[index];
        return _buildServiceCard(service, index);
      }, childCount: services.length),
    );
  }

  Widget _buildServiceCard(_ServiceItem service, int index) {
    // Removed fixed height. Using IntrinsicHeight or AspectRatio is safer, or just let column determine size.
    // For background image cover effect, we can use a Stack with Positioned.fill but the container needs constraints.
    // Setting a minimum height instead of fixed height helps.

    return Container(
      constraints: BoxConstraints(minHeight: service.isLarge ? 500 : 350),
      margin: const EdgeInsets.only(bottom: 2),
      child: Stack(
        fit: StackFit.passthrough,
        children: [
          // Background Image (Needs absolute positioning if we want it to cover, but we don't know height...)
          // Solution: Use MatchParent info? No, let's use a specialized widget or just aspect ratio.
          // Simplest fix for overflow: Don't force height unless necessary.
          // Let's us AspectRatio for the image container, and overlay content.
          Positioned.fill(
            child: Image.network(
              service.image,
              fit: BoxFit.cover,
              color: AppTheme.black.withValues(alpha: 0.5),
              colorBlendMode: BlendMode.darken,
            ),
          ),

          // Content Overlay
          Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Top Number
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      service.num,
                      style: GoogleFonts.oswald(
                        fontSize: 100, // Increased size for outline effect
                        fontWeight: FontWeight.bold,
                        foreground: Paint()
                          ..style = PaintingStyle.stroke
                          ..strokeWidth = 1
                          ..color = AppTheme.white.withValues(alpha: 0.5),
                      ),
                    ),
                    Icon(Icons.arrow_outward, color: AppTheme.orange, size: 32),
                  ],
                ),
                const SizedBox(height: 40), // Spacer
                // Bottom Text
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      service.title,
                      style: AppTheme.headingLarge.copyWith(
                        color: AppTheme.white,
                        fontSize: service.isLarge ? 48 : 36,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      service.desc,
                      style: AppTheme.bodyLarge.copyWith(
                        color: AppTheme.alabasterGrey,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 600.ms, delay: (100 * index).ms);
  }
}

class _ServiceItem {
  final String num;
  final String title;
  final String desc;
  final String image;
  final bool isLarge;

  const _ServiceItem({
    required this.num,
    required this.title,
    required this.desc,
    required this.image,
    required this.isLarge,
  });
}
