import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:xtools/xtools.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {

  void routeToLogin(){
    if(!mounted) return;
    context.push("/login");
  }

  void routeToReg(){
    if(!mounted) return;
    context.push("/register");
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                XButton(label: "Sign in",onPressed: routeToLogin),
                XButton(label: "Register",onPressed: routeToReg,)
              ],
            ),
            ),
        ),
      ),
    );
  }
}