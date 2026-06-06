import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:khomo/core/themes/appspacing.dart';
import 'package:xtools/xtools.dart';

class Errorscreen extends StatelessWidget {
  const Errorscreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                SvgPicture.asset("assets/illustrations/No data-bro.svg",height: 220,),
                Text("Oops...Something went wrong",style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w700
                ),),
                Text("No worries, tap button below to retry"),
                SizedBox(height: Appspacing.xl,),
                XButton(label: "Retry",variant: XButtonVariant.outlined,onPressed: ()=> context.go("/"))
              ],
            ),
          ),
        ),
      ),
    );
  }
}