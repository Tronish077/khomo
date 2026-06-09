import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:khomo/core/themes/appspacing.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';

class ImageRender extends StatelessWidget {
  final List<File> images;
  final void Function(int) deletionFunc;
  final int maxImages = 8;
  final VoidCallback onAddMore;

  const ImageRender({
    required this.images,
    required this.deletionFunc,
    required this.onAddMore,
    super.key
    });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: EdgeInsets.all(12.0),
      height: 200.h,
        decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(8.r)
      ),
      child: ListView.separated(
        itemCount: images.length < maxImages ? images.length + 1 : images.length,
        separatorBuilder: (_,_)=>SizedBox(width: Appspacing.md,),
        scrollDirection: Axis.horizontal,
        shrinkWrap: true,
        itemBuilder:(context, index) {
          if (index == images.length) {
            return GestureDetector(
              onTap: onAddMore,
              child: Container(
                margin: EdgeInsets.only(left: 2),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                width: 150.w,
                child: Column(
                  spacing: Appspacing.md,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.8),
                        borderRadius: BorderRadius.circular(30.r)
                      ),
                      child: Icon(Symbols.add_rounded,color: Colors.white,)),
                    Text("Add more")
                  ],
                ),
              ),
            );
          }
          
          final img = images[index];
      
          return _buildImage(img, context, () => deletionFunc(index));
          
        },),
    );
  }

  Widget _buildImage(File img, BuildContext context, VoidCallback cb){
    return Stack(
      children: [
        SizedBox(
              width: 200.w,
              height: double.infinity,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: Image.file(
                  File(img.path),
                  fit: BoxFit.cover,
                ),
              ),
          ),
          Positioned(
            right: 4,
            top: 4,
            child: GestureDetector(
              onTap: cb,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.0),
                  color: Theme.of(context).colorScheme.surfaceContainerHigh
                ),
                padding: EdgeInsets.all(8),
                child: Icon(
                  Symbols.delete_forever_rounded,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
          )
        ]
    );
  }
}