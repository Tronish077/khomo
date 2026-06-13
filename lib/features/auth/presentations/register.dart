import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:khomo/core/themes/appspacing.dart';
import 'package:khomo/core/utils/snackbar_service.dart';
import 'package:khomo/features/auth/services/auth_service.dart';
import 'package:khomo/shared/widgets/text_fields.dart';
import 'package:xtools/xtools.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController _emailController =  TextEditingController();
  final TextEditingController _password = TextEditingController();

  final _formkey = GlobalKey<FormState>();
  final _authService = AuthService();

  Future<void> submitForm()async{
    try{
    if(_formkey.currentState!.validate()){
      await _authService.signUp(
        _emailController.text.trim(), _password.text.trim()
        );
      if(!mounted) return;
      context.push("/verifyEmail",extra: _emailController.text);

    }}catch(e){
      SnackbarService.showFromException(e);
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _password.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme =  theme.textTheme;

    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Form(
            key: _formkey,
            child: Column(
              spacing: Appspacing.lg,
              children: [
                Text("Create account",style:textTheme.titleLarge?.copyWith(
                      color: theme.colorScheme.primary
                )),

                Appfield(label:"Email address",controller: _emailController,isEmail: true,),
                
                /// Password fields
                XPasswordField(
                  label: "Enter password",
                  controller: _password,
                  validator: XFormValidator.password(),
                  ),
                XPasswordField(
                  
                  label: "Confirm password",
                  validator: (value) {
                    if (value != _password.text) {
                      return 'Passwords do not match';
                    }
                    return null;
                  },
                  showStrengthIndicator: false,
                  ),
                
                /// Submit Button
                XLoadingButton(label: "Proceed",onPressed:()async{await submitForm();})             
              ],
            ),
          ),
        ),
      ),
    );
  }
}