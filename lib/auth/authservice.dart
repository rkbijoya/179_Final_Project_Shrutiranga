import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final SupabaseClient _supabase = Supabase.instance.client;

  //sign In
  Future<AuthResponse> signInWithEmailPassword(
    String email,
    String password,
  ) async {
    return await _supabase.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  //sign Up
  Future<AuthResponse> signUpWithEmailPassword(
    String email,
    String password,
  ) async {
    return await _supabase.auth.signUp(email: email, password: password);
  }

  //sign Out
  Future<void> signOut() async {
    return await _supabase.auth.signOut();
  }

  String? getCurrentUserEmail() {
    final Session = _supabase.auth.currentSession;
    final User = Session?.user;
    return User?.email;
  }

  String? getCurrentUserUid() {
    final Session = _supabase.auth.currentSession;
    final User = Session?.user;
    return User?.id;
  }
}
