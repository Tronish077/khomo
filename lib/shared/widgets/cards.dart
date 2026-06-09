import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:khomo/core/Themes/appspacing.dart';
import 'package:khomo/features/properties/models/propertiesmodel.dart';
import 'package:khomo/features/favorites/providers/saves_provider.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';
import 'package:skeletonizer/skeletonizer.dart';

Widget recommendationCard(Propertiesmodel item,BuildContext context){
  final theme = Theme.of(context);

  return Container(
    padding: EdgeInsets.all(8.0),
    decoration: BoxDecoration(
      color: theme.cardColor,
      borderRadius: BorderRadius.circular(8.r),
      border: Border.all(color: theme.colorScheme.surfaceContainer)
    ),
    child: Column(
      spacing: Appspacing.sm,
      children: [
        Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(12.r),
              child: Image.network(
                errorBuilder: (context, error, stackTrace){
                  return SizedBox(
                    height: 175.h,
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Symbols.broken_image_rounded),
                          Text("Loading error",style: theme.textTheme.bodySmall?.copyWith(color: theme.hintColor),)
                        ],
                      ),
                  );
                },
                  loadingBuilder:(context, child, loadingProgress){
                    if (loadingProgress == null) return child;
                    return SizedBox(
                    height: 170.h,
                    child: Center(
                      child: SizedBox(
                        child: CircularProgressIndicator(strokeWidth: 2)),
                    )
                    );
                    },
                item.image_urls[0],
                height: 175.h,
                fit: BoxFit.cover,
                width: double.infinity,)
              ),
              Positioned(
                right: 5,
                top: 5,
                child: Container(
                  padding: EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceBright.withValues(alpha: 0.8),
                    borderRadius: BorderRadius.circular(30.r)
                  ),
                  child: GestureDetector(
                    child: Icon( 
                    Symbols.favorite_border_rounded,
                    size: 20,
                    color: theme.colorScheme.primary,),
                  )
                ),
              )
          ],
        ),
        SizedBox(height: Appspacing.xs,),
        //tags
        _buildHeaderTags(context, item)
        ,
        Column(
         crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //title
            _buildTitle(item, context),
            //location
            _buildLocation(item, context),
            SizedBox(height: Appspacing.md,),
            //House stats
            chooseStats(item, context),
            SizedBox(height: Appspacing.lg,),
            _buildPrice(item,context)
          ],
        )
      ],
    ),
  );
}

Widget dummyRecommendationCard(BuildContext context) {
  final theme = Theme.of(context);

  return Skeletonizer(
    enabled: true,
    child: Container(
      padding: EdgeInsets.all(8.w),
      decoration: BoxDecoration(
        border: Border.all(
          color: theme.colorScheme.outlineVariant,
        ),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          ClipRRect(
            borderRadius: BorderRadius.circular(12.r),
            child: Container(
              height: 175.h,
              width: double.infinity,
              color: theme.colorScheme.surfaceContainer,
            ),
          ),

          SizedBox(height: Appspacing.md),

          // Tag
          const Text("Apartment"),

          SizedBox(height: Appspacing.md),

          // Title
          Text(
            "Modern Family House in Area 49",
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),

          SizedBox(height: Appspacing.xs),

          // Location
          Row(
            children: [
              Icon(
                Icons.location_on_rounded,
                size: 14.sp,
              ),
              SizedBox(width: Appspacing.xs),
              Expanded(
                child: Text(
                  "Area 49, Lilongwe",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall,
                ),
              ),
            ],
          ),

          SizedBox(height: Appspacing.md),

          // Stats
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 18.h,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainer,
                    borderRadius: BorderRadius.circular(6.r),
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: Appspacing.lg),

          // Price
          Text(
            "MWK 450,000",
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    ),
  );
}

Widget dummyNormalCard(BuildContext context){
  final theme = Theme.of(context);

  return Skeletonizer(
    child: Container(
      width: double.infinity,
      padding: EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        color: theme.cardColor,
        border: Border.all(color: theme.colorScheme.surfaceContainer,width: 1.5),
        borderRadius: BorderRadius.circular(8.r)
      ),
      child: Row(
        spacing: Appspacing.lg,
        children: [
          SizedBox(
            width: 120.w,
            height: 120.h,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: Container(
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainer
                ),
              ),
            )
            ),
          Expanded(
            child: Column(
              spacing: Appspacing.sm,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //header
                const Text("Header"),
                //title
                Text(
                  "Modern Family House in Area 49",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                //location
                Row(
                  children: [
                    Icon(
                      Icons.location_on_rounded,
                      size: 14.sp,
                    ),
                    SizedBox(width: Appspacing.xs),
                    Expanded(
                      child: Text(
                        "Area 49, Lilongwe",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall,
                      ),
                    ),
                  ],
                ),
                //stats
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 18.h,
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surfaceContainer,
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: Appspacing.xs),
                //price
                Text(
                  "MWK 450,000",
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    ),
  );

}

class NormalFeedCard extends ConsumerWidget{
  final Propertiesmodel item;
  final BuildContext context;

  const NormalFeedCard({
    super.key,
    required this.context,
    required this.item
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isSaved = ref.watch(savesProvider).value?.any((p) => p.id == item.id);
    
    return Container(
    width: double.infinity,
    padding: EdgeInsets.all(8.0),
    decoration: BoxDecoration(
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
                child: Image.network(
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: theme.colorScheme.surfaceContainerHigh,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Symbols.broken_image_rounded, size: 24),
                        Text("Loading error",style: theme.textTheme.bodySmall?.copyWith(color: theme.hintColor),)
                      ],
                    ),
                  ),
                  loadingBuilder:(context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return SizedBox(
                      child: Center(child: CircularProgressIndicator(strokeWidth: 2))
                    );
                  },
                  item.image_urls[0],
                  fit: BoxFit.cover,),
              )
              ),
              // Like Button
              Positioned(
                right: 5,
                top: 5,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceBright.withValues(alpha: 0.8),
                    borderRadius: BorderRadius.circular(30.r)
                  ),
                  child: GestureDetector(
                    child: Icon( 
                    isSaved == true ? Icons.favorite_rounded : Symbols.favorite_border_rounded,
                    size: 18,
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
              _buildHeaderTags(context, item),
              _buildTitle(item, context),
              _buildLocation(item, context),
              chooseStats(item, context),
              SizedBox(height: Appspacing.xs),
              _buildPrice(item, context)
            ],
          ),
        )
      ],
    ),
  );
  }
}
//HELPERS 
Widget chooseStats(Propertiesmodel item,BuildContext context){
  switch (item.type.name){
    case "Hostel":
      return _buildHostelStats(item, context);

    case "House":
      return _buildHouseStats(item, context);

    case "Land":
      return _buildLandStats(item, context);

    case "Quarters":
      return _buildQuarterStats(item, context);

    default:
      debugPrint(item.type.toString());
      return _buildHouseStats(item, context);
  }
}

Widget _buildLocation(Propertiesmodel item, BuildContext context){
  final theme= Theme.of(context);
    return Row(
      spacing: Appspacing.sm,
      children: [
        Icon(Icons.location_pin,size: 14,color: theme.hintColor),
        Expanded(
          child: Text(
            maxLines: 1,
            " ${item.city}, ${item.area}",style: theme.textTheme.bodySmall?.copyWith(
            overflow: TextOverflow.ellipsis,
            color: theme.hintColor
          ),),
        )
      ],
    );
}

Widget _buildPrice(Propertiesmodel item, BuildContext context){
  final theme = Theme.of(context);
    return 
    item.listing_type == ListingType.rent ?
    RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: "MWK ${NumberFormat("#,###").format(item.price)}",
              style: theme.textTheme.titleMedium?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w700
            ),
          ),
          TextSpan(
            text: " /month",
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.hintColor,
              fontWeight: FontWeight.w500
            ),
          )
        ]
      ),
      ): 
      Text(
        "MWK ${NumberFormat("#,###").format(item.price)}",
          style: theme.textTheme.titleMedium?.copyWith(
            color: theme.colorScheme.primary,
            fontWeight: FontWeight.w700
        ),
      )
      ;
}

Widget _buildTitle(Propertiesmodel item,BuildContext context){
  final theme = Theme.of(context);
  return Text(
      maxLines: 1,
      item.title,style: theme.textTheme.titleSmall?.copyWith(
      fontWeight: FontWeight.w600,
      overflow: TextOverflow.ellipsis
    ),);
}

Widget _buildHeaderTags(BuildContext context,Propertiesmodel item){
  final theme = Theme.of(context);
  return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8,vertical: 2),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerHigh,
                borderRadius:BorderRadius.circular(4.r)
              ),
              child: Text(item.type.name,style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w500
              ),),
            ),
          ],
        );
}

Widget _statCard(List<Map<String,dynamic>> stats,BuildContext context){
  final theme = Theme.of(context);
  return Wrap(
    runSpacing: 8.0,
      children: 
          stats.map((stat)=>Container(
          padding: EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4.r),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: Appspacing.sm,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8,vertical: 2),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4.r),
                  color: theme.colorScheme.surfaceContainerHigh
                ),
                child: Row(
                  spacing: Appspacing.sm,
                  children: [
                    Icon(stat['icon'],size: 18,color: theme.colorScheme.primary,),
                    Text("${stat['label']}",style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.hintColor
                    ),),
                  ],
                ),
              ),
            ],
          ),
        )).toList()
      ,
  );
}

//stats section
Widget _buildLandStats(Propertiesmodel item,BuildContext context){
  
  final List<Map<String,dynamic>> stats = [
    if(item.size!=null){"label": "${NumberFormat("#,###").format(item.size)} ${item.unit?.name}","icon":Symbols.measuring_tape_rounded},
    if(item.land_type!=null){"label":"${item.land_type?.name}","icon":Symbols.landscape_rounded},
  ];

  return _statCard(stats, context);
}

 Widget _buildQuarterStats(Propertiesmodel item,BuildContext context){  
  final List<Map<String,dynamic>> stats = [
    if(item.bedrooms!=null){"label":"${item.bedrooms} Bed","icon":Symbols.bed_rounded},
    if(item.bathrooms!=null){"label":"${item.bathrooms} Bath","icon":Symbols.shower_rounded},
    if(item.amenities.contains("Self Contained") == true){"label":"Self-Contained","icon":Symbols.cottage_rounded}
  ];

  return _statCard(stats, context);
}

 Widget _buildHouseStats(Propertiesmodel item,BuildContext context){
  
  final List<Map<String,dynamic>> stats = [
    {"label":item.bedrooms == 1 ? "Single" : "${item.bedrooms} Bed","icon":Symbols.bed_rounded},
    {"label":"${item.bathrooms} Bath","icon":Symbols.shower_rounded},
    if(item.amenities.contains("Self Contained") == true){"label":"Self-contained","icon":Symbols.cottage_rounded},
  ];

  return _statCard(stats, context);
}

 Widget _buildHostelStats(Propertiesmodel item,BuildContext context){
  
  final List<Map<String,dynamic>> stats = [
    if(item.room_capacity != null){"label":item.room_capacity == 1 ? "Single" : "${item.room_capacity} Sharing","icon":Symbols.bed_rounded},
    // if(item.selfContained == true){"label":"Contained","icon":Symbols.shower_rounded},
    if(item.amenities.contains("Wi-Fi")== true){"icon":Symbols.wifi_rounded , "label":"Wi-fi"},
    if(item.bathrooms != null){"label":item.bathrooms! == 1 ? "Shared Bath" : "${item.bathrooms} Bath","icon":Symbols.shower_rounded}
  ];

  return _statCard(stats, context);
}
