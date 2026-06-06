import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khomo/features/auth/services/auth_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final authStateprovider = StreamProvider<AuthState>((ref){
  return AuthService().authStateChanges;
});