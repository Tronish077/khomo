import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khomo/core/utils/error_handler.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final _auth = Supabase.instance.client.auth;

  Future<AuthResponse> signUp(String email, String password) async {
    try {
      return await _auth.signUp(email: email, password: password);
    } catch (e) {
      throw ErrorHandler.handle(e);
    }
  }

  Future<AuthResponse> signIn(String email, String password) async {
    try {
      return await _auth.signInWithPassword(email: email, password: password);
    } catch (e) {
      throw ErrorHandler.handle(e);
    }
  }

  Future getUserProfile()async{
    final user = Supabase.instance.client.auth.currentUser;
    if(user == null) return;
    try{
      final client = Supabase.instance.client;
      return await client
        .from("users")
        .select()
        .eq("id", user.id)
        .maybeSingle();
    }catch(e){
      rethrow;
    }
  }

  Future createProfile(String name, String role, String phone)async{
    final user = _auth.currentSession?.user;
    if(user == null) return;
    try{
      final client = Supabase.instance.client;
      await client
        .from("users")
        .insert({
          "id":user.id,
          "email":user.email,
          "name":name,
          "role":role,
          "phone":phone
        });
    }catch(e){
      rethrow;
    }
  }

  Future<void> signOut(WidgetRef ref) async {
    try {
      await _auth.signOut();
    } catch (e) {
      throw ErrorHandler.handle(e);
    }
  }

  Future<void> resetPassword(String email) async {
    try {
      await _auth.resetPasswordForEmail(email);
    } catch (e) {
      throw ErrorHandler.handle(e);
    }
  }

  Future<void> resendEmail(String email)async{
    try{
      await _auth.resend(
        type: OtpType.signup,
        email: email
        );
    }catch(e){
      ErrorHandler.handle(e);
    }
  }

  User? get currentUser => _auth.currentUser;

  Stream<AuthState> get authStateChanges => _auth.onAuthStateChange;
}