import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khomo/features/auth/presentations/complete_profile.dart';
import 'package:khomo/features/auth/presentations/onboarding.dart';
import 'package:khomo/features/auth/presentations/splash_screen.dart';
import 'package:khomo/features/auth/providers/authstate_provider.dart';
import 'package:khomo/features/auth/providers/user_provider.dart';
import 'package:khomo/shared/presentations/error_screen.dart';
import 'package:khomo/shared/presentations/loading_screen.dart';
import 'package:khomo/shared/widgets/app_nav.dart';

class AuthGate extends ConsumerWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateprovider);

    return authState.when(
      loading: () => const Splashscreen(),

      error: (_, __) => Errorscreen(
        onRetry: () => ref.invalidate(authStateprovider),
      ),

      data: (state) {
        final user = state.session?.user;

        // Not authenticated
        if (user == null) {
          return const Onboarding();
        }

        // Authenticated -> check profile
        final userData = ref.watch(userProvider);

        return userData.when(
          loading: () => const Loadingscreen(),

          error: (e, stack) {
            debugPrint("User profile error: $e");

            // Optional:
            // Future.microtask(() async {
            //   await Supabase.instance.client.auth.signOut();
            // });

            return Errorscreen(
              onRetry: () => ref.invalidate(userProvider),
            );
          },

          data: (profile) {
            // User exists in auth but no profile yet
            if (profile == null) {
              return const Completeprofile();
            }

            // Fully onboarded
            return const AppNav();
          },
        );
      },
    );
  }
}
