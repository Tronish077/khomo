import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:khomo/core/themes/appspacing.dart';
import 'package:khomo/core/utils/snackbar_service.dart';
import 'package:khomo/features/auth/services/auth_service.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';
import 'package:xtools/xtools.dart';

class Verifymail extends StatefulWidget {
  final String email;

  const Verifymail({
    super.key,
    required this.email
  });

  @override
  State<Verifymail> createState() => _VerifymailState();
}

class _VerifymailState extends State<Verifymail> {

  int _secondsLeft = 60;
  Timer? _timer;
  bool _canResend = false;
  final _authService = AuthService();

  Future<void> routeToLogin() async {
    if (!mounted) return;
    context.go("/login");
  }

  void startCooldown() {
  _canResend = false;
  _secondsLeft = 60;

  _timer?.cancel();

  _timer = Timer.periodic(
    const Duration(seconds: 1),
    (timer) {
      if (_secondsLeft == 0) {
        timer.cancel();

        setState(() {
          _canResend = true;
        });
      } else {
        setState(() {
          _secondsLeft--;
        });
      }
    },
  );
}

  Future<void> resendEmail()async{
    _authService.resendEmail(widget.email.trim());
    SnackbarService.showInfo("A new verification email has been sent.");
  }

  @override
  void initState() {
    startCooldown();
    super.initState();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: SvgPicture.asset(
          "assets/logos/khomo.svg",
          color: theme.primaryColor,
          height: 20,
        ),
        actionsPadding: EdgeInsets.zero,
        centerTitle: true,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(
                    Symbols.mark_email_unread_rounded,
                    size: 80,
                    color: theme.primaryColor,
                  ),
                  SizedBox(height: Appspacing.lg),

                  Text(
                    "Check your email inbox",
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: Appspacing.md),
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                        color: theme.colorScheme.onSurface.withValues(alpha: 0.8),
                      ),
                      children: [
                        const TextSpan(
                          text:'Click the link in your inbox to continue setting up your account.',
                        ),
                        const TextSpan(
                          text: " We've sent a verification link to\n",
                        ),
                        TextSpan(
                          text: widget.email,
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: Appspacing.xl),

                  //ACTION BUTTONS
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      //proceed to Login
                      XButton(
                        label: "Proceed to Login",
                        onPressed: () async {
                          await routeToLogin();
                        },
                        height: 50,
                      ),
                      SizedBox(height: Appspacing.md),

                      //resend email
                      XButton(
                        label: _canResend ? "Resend email" : "Resend available in ($_secondsLeft s)",
                        variant: XButtonVariant.text,
                        onPressed: _canResend ? (){
                          resendEmail();
                          startCooldown();
                        } :  null,
                        height: 50,
                      ),
                    
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
