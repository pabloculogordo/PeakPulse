import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_stripe/flutter_stripe.dart';

import 'config/supabase_config.dart';
import 'config/stripe_config.dart';
import 'config/theme.dart';
import 'services/auth_service.dart';
import 'pages/landing_page.dart';
import 'pages/auth_page.dart';
import 'pages/dashboard_page.dart';
import 'pages/subscription_page.dart';
import 'pages/services_page.dart';
import 'pages/ar_vr_page.dart';
import 'pages/contact_page.dart';
import 'pages/legal/privacy_page.dart';
import 'pages/legal/terms_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Supabase
  await Supabase.initialize(
    url: SupabaseConfig.supabaseUrl,
    anonKey: SupabaseConfig.supabaseAnonKey,
  );

  // Initialize Stripe
  Stripe.publishableKey = StripeConfig.publishableKey;

  runApp(const PeakPulseApp());
}

class PeakPulseApp extends StatelessWidget {
  const PeakPulseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => AuthService())],
      child: MaterialApp(
        title: 'PeakPulse - Gimnasio Digital',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        initialRoute: '/',
        routes: {
          '/': (context) => const LandingPage(),
          '/auth': (context) => const AuthPage(),
          '/dashboard': (context) => const DashboardPage(),
          '/subscription': (context) => const SubscriptionPage(),
          '/services': (context) => const ServicesPage(),
          '/ar-vr': (context) => const ArVrPage(),
          '/contact': (context) => const ContactPage(),
          '/privacy': (context) => const PrivacyPage(),
          '/terms': (context) => const TermsPage(),
        },
      ),
    );
  }
}
