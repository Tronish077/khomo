import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:khomo/features/auth/presentations/auth_gate.dart';
import 'package:khomo/features/auth/presentations/complete_profile.dart';
import 'package:khomo/features/auth/presentations/login.dart';
import 'package:khomo/features/auth/presentations/onboarding.dart';
import 'package:khomo/features/auth/presentations/register.dart';
import 'package:khomo/features/auth/presentations/verify_mail.dart';
import 'package:khomo/features/properties/presentation/post_details.dart';
import 'package:khomo/features/properties/presentation/post_screen.dart';
import 'package:khomo/shared/widgets/app_nav.dart';

final goRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const AuthGate()),
      GoRoute(path: "/login", builder: (context, state) => const LoginScreen()),
      GoRoute(
        path: "/register",
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: "/verifyEmail",
        builder: (context, state) => Verifymail(email: state.extra.toString()),
      ),
      GoRoute(
        path: "/Onboarding",
        builder: (context, state) => const Onboarding(),
      ),
      GoRoute(
        path: "/CompleteProfile",
        builder: (context, state) => Completeprofile(),
      ),
      GoRoute(path: "/producerHome", builder: (context, state) => AppNav()),
      GoRoute(
        path: "/createPost",
        pageBuilder:(context, state) => MaterialPage(
          fullscreenDialog: true,
          child: const Postscreen()
        )
        ), 
      GoRoute(
        path: "/createPost/details",
        builder: (context, state) => Postdetails(selectedOpt: state.extra.toString(),),
      ),
    ],
  );
});
