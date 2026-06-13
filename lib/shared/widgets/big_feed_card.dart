import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:khomo/core/themes/appspacing.dart';
import 'package:khomo/core/utils/snackbar_service.dart';
import 'package:khomo/features/favorites/providers/saves_provider.dart';
import 'package:khomo/features/properties/models/propertiesmodel.dart';
import 'package:khomo/shared/widgets/cards.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';

class BigFeedCard extends ConsumerStatefulWidget {
  final Propertiesmodel item;

  const BigFeedCard({
     super.key,
     required this.item
    });

  @override
  ConsumerState<BigFeedCard> createState() => _BigFeedCardState();
}

class _BigFeedCardState extends ConsumerState<BigFeedCard> {
  final customwidgets = CustomWidgets();
  int currentIndex = 0;
  bool isSaving = false;
  
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isSaved = ref.watch(savesProvider).value?.any((p)=> p.id == widget.item.id) ?? false;
    
    return Container(
    padding: EdgeInsets.all(8.0),
    decoration: BoxDecoration(
      color: theme.cardColor,
      borderRadius: BorderRadius.circular(8.r),
      boxShadow: [
          BoxShadow(
            blurRadius: 8,
            offset: Offset(0, 2),
            color: Colors.black.withValues(alpha: 0.05),
          ),
        ],
      border: Border.all(color: theme.colorScheme.surfaceContainer)
    ),
    child: Column(
      spacing: Appspacing.sm,
      children: [
        Stack(
          children: [
            AspectRatio(
              aspectRatio: 16/9,
              child: ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(12.r),
                child: CarouselSlider(
                  options: CarouselOptions(
                    viewportFraction: 1.0,
                    enableInfiniteScroll: false,
                    onPageChanged: (index, reason) => setState(() {
                      currentIndex = index;
                    }),
                  ),
                  items:widget.item.imageUrls.map((e){
                    return CachedNetworkImage(
                      imageUrl: e,
                      fit: BoxFit.cover,
                      width: double.infinity,

                      progressIndicatorBuilder: (
                        context,
                        url,
                        downloadProgress,
                      ) {
                        return const Center(
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        );
                      },

                      errorWidget: (context,url,error){
                        return Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Symbols.broken_image_rounded),
                            Text(
                              "Loading error",
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.hintColor,
                              ),
                            ),
                          ],
                        );
                      },
                    );
                  }
                  ).toList(),
                )
                )
                ),
  
            Positioned(
              left: 4,
              top: 4,
              child: Container(
                decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 8,
                          offset: Offset(0, 2),
                          color: Colors.black.withValues(alpha: 0.05),
                        ),
                      ],
                    color: theme.colorScheme.surfaceBright.withValues(alpha: 1),
                    borderRadius: BorderRadius.circular(30.r)
                  ),
                padding: EdgeInsets.symmetric(horizontal: 10.0,vertical: 2.0),
                child: Text("${currentIndex+1}/${widget.item.imageUrls.length}",style: theme.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w500
                ),),
              ),
            ),

            Positioned(
                right: 5,
                top: 5,
                child: Container(
                  padding: EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceBright.withValues(alpha: 1),
                    borderRadius: BorderRadius.circular(30.r)
                  ),
                  child: InkWell(
                    onTap:isSaving ? null : ()async{
                        String message;
                        try{
                          setState(() => isSaving = true);
                          message  = await ref
                                        .read(savesProvider.notifier)
                                        .toggleSave(widget.item);
                          if (!mounted) return;
                          SnackbarService.showSuccess(message);
                        }catch(e){
                          if(!mounted)return;
                          SnackbarService.showFromException(e);
                          
                        }finally{
                          if(mounted){
                          setState(()=>isSaving = false);
                          }
                        }
                      },
                    child:isSaving ? 
                      SizedBox(
                        width: 18.w,
                        height: 18.h,
                        child: CircularProgressIndicator(strokeWidth: 2,),
                      ):
                      Icon( 
                      isSaved == true ? Icons.favorite_rounded : Symbols.favorite_border_rounded,
                      size: 22,
                      color: theme.colorScheme.primary
                      ),
                  )
                ),
              )
          ],
        ),
        SizedBox(height: Appspacing.xs,),
        //tags
        customwidgets.buildHeaderTags(context, widget.item)
        ,
        Column(
         crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //title
            customwidgets.buildTitle(widget.item, context),
            //location
            SizedBox(height: Appspacing.sm,),
            customwidgets.buildLocation(widget.item, context),
            SizedBox(height: Appspacing.md,),
            //House stats
            customwidgets.chooseStats(widget.item, context),
            SizedBox(height: Appspacing.lg,),
            customwidgets.buildPrice(widget.item,context)
          ],
        )
      ],
    ),
  );
  }
}