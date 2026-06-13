import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:khomo/core/Themes/appspacing.dart';
import 'package:xtools/xtools.dart';

class EmptyState extends StatelessWidget {
  final IconData? icon;
  final bool? actionButton;
  final double? iconSize;
  final bool? disableBackground;
  final String? buttonLabel;
  final String title;
  final String subtitle;

  const EmptyState({
    super.key,
    required this.icon,
    this.iconSize,
    this.actionButton,
    this.buttonLabel,
    this.disableBackground,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: disableBackground == null ? 
        Theme.of(context).colorScheme.primary.withValues(alpha: 0.075) : Colors.transparent,
      ),
      width: double.infinity,
      height: 200.h,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          //Header Icon
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Theme.of(
                context,
              ).colorScheme.primary.withValues(alpha: 0.15),
            ),
            child: Icon(
              icon,
              size: iconSize ?? 25.h,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          SizedBox(height: Appspacing.lg),
          Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          SizedBox(height: Appspacing.xs,),
          Text(
            subtitle,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: Theme.of(context).hintColor),
          ),
          SizedBox(height: Appspacing.md,),
          if(actionButton==true)XButton(label:buttonLabel ?? "Post Property",onPressed:()=>context.go("/createPost"),)
        ],
      ),
    );
  }
}

// EMPTY STATE SKELETON
// ACTIONBUTTON
