import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khomo/features/auth/models/user_model.dart';
import 'package:khomo/features/auth/repositories/userdatarepo.dart';

import 'package:khomo/features/auth/providers/authstate_provider.dart';

class UserNotifier extends AsyncNotifier<UserModel?>{
  final userrepo = Userdatarepo();

  @override
  FutureOr<UserModel?> build() async{
    final authState = ref.watch(authStateprovider);
    
    // If there is no authenticated user session yet, return null immediately.
    if (authState.value?.session?.user == null) {
      return null;
    }

    return await userrepo.getUserProfile();
  }

  Future<void> refresh() async{
    state = const AsyncLoading();
    state = await AsyncValue.guard(()=>userrepo.getUserProfile());
  }
  
}

final userProvider = AsyncNotifierProvider<UserNotifier,UserModel?>(
  UserNotifier.new
);