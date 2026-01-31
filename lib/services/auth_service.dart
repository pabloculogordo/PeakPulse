import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/user_model.dart';

class AuthService extends ChangeNotifier {
  final SupabaseClient _supabase = Supabase.instance.client;
  UserModel? _user;
  bool _isLoading = false;

  UserModel? get user => _user;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _user != null;

  AuthService() {
    _init();
  }

  Future<void> _init() async {
    final session = _supabase.auth.currentSession;
    if (session != null) {
      await _loadUserProfile(session.user.id);
    }

    _supabase.auth.onAuthStateChange.listen((data) async {
      final session = data.session;
      if (session != null) {
        await _loadUserProfile(session.user.id);
      } else {
        _user = null;
        notifyListeners();
      }
    });
  }

  Future<void> _loadUserProfile(String userId) async {
    try {
      final response = await _supabase
          .from('profiles')
          .select()
          .eq('id', userId)
          .maybeSingle();

      if (response != null) {
        _user = UserModel.fromJson(response);
      } else {
        // Create profile from auth user if it doesn't exist
        final authUser = _supabase.auth.currentUser;
        if (authUser != null) {
          final newUser = UserModel(
            id: authUser.id,
            email: authUser.email ?? '',
            name:
                authUser.userMetadata?['full_name'] ??
                authUser.userMetadata?['name'],
            avatarUrl: authUser.userMetadata?['avatar_url'],
            createdAt: DateTime.now(),
            subscriptionPlan: 'free',
            subscriptionStatus: 'active',
          );

          // Try to insert new profile
          try {
            await _supabase.from('profiles').insert(newUser.toJson());
            _user = newUser;
          } catch (e) {
            debugPrint('Error creating profile: $e');
            _user = newUser; // Fallback to local
          }
        }
      }
      notifyListeners();
    } catch (e) {
      debugPrint('Error loading profile: $e');
      // Create basic user from auth
      final authUser = _supabase.auth.currentUser;
      if (authUser != null) {
        _user = UserModel(
          id: authUser.id,
          email: authUser.email ?? '',
          createdAt: DateTime.now(),
        );
        notifyListeners();
      }
    }
  }

  Future<void> signInWithEmail(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    try {
      await _supabase.auth.signInWithPassword(email: email, password: password);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> signUpWithEmail(
    String email,
    String password,
    String name,
  ) async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await _supabase.auth.signUp(
        email: email,
        password: password,
        data: {'full_name': name},
      );

      // Create profile record explicitly if needed
      if (response.user != null) {
        await _supabase.from('profiles').upsert({
          'id': response.user!.id,
          'email': email,
          'full_name': name,
          'subscription_plan': 'free',
          'created_at': DateTime.now().toIso8601String(),
        });
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> signInWithGoogle() async {
    _isLoading = true;
    notifyListeners();

    try {
      await _supabase.auth.signInWithOAuth(
        OAuthProvider.google,
        redirectTo: kIsWeb ? null : 'com.peakpulse.app://login-callback',
      );
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> signOut() async {
    await _supabase.auth.signOut();
    _user = null;
    notifyListeners();
  }

  Future<void> resetPassword(String email) async {
    await _supabase.auth.resetPasswordForEmail(email);
  }

  Future<void> updateSubscription({
    required String plan,
    required String status,
    DateTime? expiresAt,
  }) async {
    if (_user == null) return;

    try {
      await _supabase
          .from('profiles')
          .update({
            'subscription_plan': plan,
            'subscription_status': status,
            'plan_expires_at': expiresAt?.toIso8601String(),
          })
          .eq('id', _user!.id);

      // Refresh local user
      await _loadUserProfile(_user!.id);
    } catch (e) {
      debugPrint('Error updating subscription: $e');
      rethrow;
    }
  }
}
