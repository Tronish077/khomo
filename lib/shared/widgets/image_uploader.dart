import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:khomo/core/themes/appspacing.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';

class ImageUploader extends StatefulWidget {
  const ImageUploader({super.key});

  @override
  State<ImageUploader> createState() => _ImageUploaderState();
}

class _ImageUploaderState extends State<ImageUploader> {
  final int maxImages = 8;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      height: 200.h,
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(8.r)
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(8.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.r),
              color: theme.colorScheme.primary
            ),
            child: Icon(Symbols.add_rounded,color: theme.colorScheme.onPrimary,),
          ),
          SizedBox(height: Appspacing.md,),
          Text("Upload Images",style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600
          ),),
          Text("Add at least 2 photos (maximum $maxImages).",style: theme.textTheme.bodySmall?.copyWith(
            color: theme.hintColor
          ),)
        ],
      ),
    );
  }
}