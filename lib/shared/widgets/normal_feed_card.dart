import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:khomo/core/themes/appspacing.dart';
import 'package:khomo/core/utils/snackbar_service.dart';
import 'package:khomo/features/favorites/providers/saves_provider.dart';
import 'package:khomo/features/properties/models/propertiesmodel.dart';
import 'package:khomo/shared/widgets/cards.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';

class NormalFeedCard extends ConsumerStatefulWidget {
  final Propertiesmodel item;

  const NormalFeedCard({
    super.key,
    required this.item
    });

  @override
  ConsumerState<NormalFeedCard> createState() => _NormalFeedCardState();
}

class _NormalFeedCardState extends ConsumerState<NormalFeedCard> {
  bool isSaving = false;
  final customwidgets = CustomWidgets();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isSaved = ref.watch(savesProvider).value?.any((p) => p.id == widget.item.id) ?? false;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            blurRadius: 8,
            offset: Offset(0, 2),
            color: Colors.black.withValues(alpha: 0.05),
          ),
        ],
        color: theme.cardColor,
        border: Border.all(color: theme.colorScheme.surfaceContainer,width: 1.5),
        borderRadius: BorderRadius.circular(8.r)
      ),
      child: Row(
        spacing: Appspacing.lg,
        children: [
          //IMAGE
          Stack(
            children: [
              SizedBox(
                width: 120.w,
                height: 120.h,
                child: ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(8.0),
                  child: CachedNetworkImage(
                    imageUrl: widget.item.imageUrls[0],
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

                    errorWidget: (
                      context,
                      url,
                      error,
                    ) {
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
                  ),
                )
                ),
                // Like Button
                Positioned(
                  right: 5,
                  top: 5,
                  child: Container(
                    padding: const EdgeInsets.all(6),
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
                      child: isSaving ? 
                      SizedBox(
                        width: 18.h,
                        height: 18.h,
                        child: CircularProgressIndicator(strokeWidth: 2,))
                      :
                      Icon( 
                      isSaved == true ? Icons.favorite_rounded : Symbols.favorite_border_rounded,
                      size: 22,
                      color: theme.colorScheme.primary,),
                    )
                  ),
                )
            ],
          ),
          //DETAILS
          Expanded(
            child: Column(
              spacing: Appspacing.sm,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                customwidgets.buildHeaderTags(context, widget.item),
                customwidgets.buildTitle(widget.item, context),
                customwidgets.buildLocation(widget.item, context),
                customwidgets.chooseStats(widget.item, context),
                SizedBox(height: Appspacing.xs),
                customwidgets.buildPrice(widget.item, context)
              ],
            ),
          )
        ],
      ),
    );
  }
}