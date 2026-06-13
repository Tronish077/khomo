import 'package:flutter/material.dart';
import 'package:khomo/core/themes/appspacing.dart';
import 'package:khomo/core/utils/snackbar_service.dart';
import 'package:khomo/features/auth/services/auth_service.dart';
import 'package:go_router/go_router.dart';
import 'package:khomo/shared/widgets/text_fields.dart';
import 'package:xtools/xtools.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _authService = AuthService();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future emailLogin()async{
    if(_formKey.currentState!.validate()){
      try{
      await _authService.signIn(
        _emailController.text.trim(),
        _passwordController.text.trim());
      if (mounted) {
        context.go('/');
      }
      }catch(e){
        SnackbarService.showFromException(e);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme =  theme.textTheme;

    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing:Appspacing.lg,
                children: [
                  Text("Login",style:textTheme.titleLarge?.copyWith(
                    color: theme.colorScheme.primary
                  )),
                  Appfield(label:"Email address",controller: _emailController,isEmail: true),
                  XPasswordField(
                    label: "Enter password",
                    validator: (value){
                      if(value == null || value.trim().isEmpty){
                        return "Password is required";
                      }
                      return null;
                    },
                    controller: _passwordController,
                    showStrengthIndicator: false,),
                  XLoadingButton(label: "Login",onPressed: ()async{
                    await emailLogin();
                  })
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}