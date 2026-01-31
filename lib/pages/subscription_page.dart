import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../config/theme.dart';
import '../widgets/app_drawer.dart';
import '../widgets/peak_pulse_app_bar.dart';
import '../services/auth_service.dart';
import '../services/payment_service.dart';

class SubscriptionPage extends StatefulWidget {
  const SubscriptionPage({super.key});

  @override
  State<SubscriptionPage> createState() => _SubscriptionPageState();
}

class _SubscriptionPageState extends State<SubscriptionPage> {
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    final authService = context.watch<AuthService>();
    final user = authService.user;
    final isPremium = user?.subscriptionPlan == 'premium';

    return Scaffold(
      backgroundColor: AppTheme.black,
      drawer: const AppDrawer(),
      appBar: const PeakPulseAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            _buildCurrentPlanCard(user?.subscriptionPlan ?? 'Free'),
            const SizedBox(height: 32),
            Text(
              'Elige tu plan',
              style: AppTheme.headingMedium.copyWith(color: AppTheme.white),
            ),
            const SizedBox(height: 24),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _buildPlanCard(
                    title: 'Free',
                    price: '\$0',
                    features: [
                      'Acceso básico AR',
                      'Seguimiento simple',
                      'Comunidad',
                    ],
                    isCurrent: !isPremium,
                    onTap: () {}, // Already active
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildPlanCard(
                    title: 'Premium',
                    price: '\$9.99',
                    features: [
                      'Todo lo de Free',
                      'Entrenador IA avanzado',
                      'Estadísticas detalladas',
                      'Rutinas personalizadas',
                      'Sin anuncios',
                    ],
                    isCurrent: isPremium,
                    isRecommended: true,
                    onTap: () => _handleUpgrade(authService),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCurrentPlanCard(String currentPlan) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.prussianBlue.withValues(alpha: 0.8),
            AppTheme.black,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.prussianBlue),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppTheme.orange.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.star, color: AppTheme.orange),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Tu Plan Actual',
                style: AppTheme.bodySmall.copyWith(
                  color: AppTheme.alabasterGrey,
                ),
              ),
              Text(
                currentPlan.toUpperCase(),
                style: AppTheme.headingSmall.copyWith(color: AppTheme.white),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPlanCard({
    required String title,
    required String price,
    required List<String> features,
    required bool isCurrent,
    bool isRecommended = false,
    required VoidCallback onTap,
  }) {
    final borderColor = isRecommended
        ? AppTheme.orange
        : AppTheme.alabasterGrey.withValues(alpha: 0.3);

    return GestureDetector(
      onTap: isCurrent ? null : onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppTheme.white.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: borderColor,
                width: isRecommended ? 2 : 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (isRecommended) ...[const SizedBox(height: 8)],
                Text(
                  title,
                  style: AppTheme.headingSmall.copyWith(color: AppTheme.white),
                ),
                const SizedBox(height: 8),
                Text(
                  '$price/mes',
                  style: AppTheme.headingMedium.copyWith(
                    color: isRecommended ? AppTheme.orange : AppTheme.white,
                  ),
                ),
                const SizedBox(height: 24),
                ...features.map(
                  (feature) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      children: [
                        Icon(
                          Icons.check_circle_outline,
                          size: 16,
                          color: isRecommended
                              ? AppTheme.orange
                              : AppTheme.alabasterGrey,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            feature,
                            style: AppTheme.bodySmall.copyWith(
                              color: AppTheme.alabasterGrey,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: isCurrent
                      ? OutlinedButton(
                          onPressed: null,
                          child: const Text('ACTUAL'),
                        )
                      : ElevatedButton(
                          onPressed: _isLoading ? null : onTap,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isRecommended
                                ? AppTheme.orange
                                : AppTheme.white,
                            foregroundColor: isRecommended
                                ? AppTheme.white
                                : AppTheme.black,
                          ),
                          child: _isLoading && isRecommended
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: AppTheme.white,
                                  ),
                                )
                              : const Text('ELEGIR'),
                        ),
                ),
              ],
            ),
          ),
          if (isRecommended)
            Positioned(
              top: -12,
              right: 20,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppTheme.orange,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'POPULAR',
                  style: AppTheme.bodySmall.copyWith(
                    color: AppTheme.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 10,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Future<void> _handleUpgrade(AuthService authService) async {
    setState(() => _isLoading = true);

    try {
      // 1. Init payment sheet
      // Note: In real app, amount should come from backend based on plan ID
      await PaymentService().initPaymentSheet(
        amount: '999', // $9.99
        currency: 'usd',
        customerId: authService.user?.stripeCustomerId ?? 'cus_mock_id',
      );

      // 2. Present payment sheet
      await PaymentService().presentPaymentSheet();

      // 3. If successful (no exception thrown), update profile
      // In real app, this should happen via Webhook from Stripe to your Backend
      await authService.updateSubscription(
        plan: 'premium',
        status: 'active',
        expiresAt: DateTime.now().add(const Duration(days: 30)),
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('¡Bienvenido a Premium! 🚀'),
            backgroundColor: AppTheme.orange,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error en el pago: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }
}
