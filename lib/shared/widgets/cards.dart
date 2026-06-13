import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:khomo/core/Themes/appspacing.dart';
import 'package:khomo/features/properties/models/propertiesmodel.dart';

import 'package:material_symbols_icons/material_symbols_icons.dart';
import 'package:skeletonizer/skeletonizer.dart';


class CustomWidgets{

  Widget dummyRecommendationCard(BuildContext context) {
  final theme = Theme.of(context);

  return Skeletonizer(
    enabled: true,
    child: Container(
      padding: EdgeInsets.all(8.w),
      decoration: BoxDecoration(
        border: Border.all(color: theme.colorScheme.surfaceContainer),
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

//HELPERS 
  Widget chooseStats(Propertiesmodel item,BuildContext context){
  switch (item.type.name){
    case "hostel":
      return buildHostelStats(item, context);

    case "house":
      return buildHouseStats(item, context);

    case "land":
      return buildLandStats(item, context);

    case "quarters":
      return buildQuarterStats(item, context);

    default:
      debugPrint(item.type.toString());
      return buildHouseStats(item, context);
  }
}

  Widget buildLocation(Propertiesmodel item, BuildContext context){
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

  Widget buildPrice(Propertiesmodel item, BuildContext context){
  final theme = Theme.of(context);
    return 
    item.listingType == ListingType.rent ?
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

  Widget buildTitle(Propertiesmodel item,BuildContext context){
  final theme = Theme.of(context);
  return Text(
      maxLines: 1,
      item.title,style: theme.textTheme.titleSmall?.copyWith(
      fontWeight: FontWeight.w600,
      overflow: TextOverflow.ellipsis
    ),);
}

  Widget buildHeaderTags(BuildContext context,Propertiesmodel item){
  final theme = Theme.of(context);
  final List<String> infoTags = [item.type.name, item.listingType.name];
  return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ...infoTags.map((tag)=>Container(
              padding: EdgeInsets.symmetric(horizontal: 8,vertical: 2),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerHigh,
                borderRadius:BorderRadius.circular(4.r)
              ),
              child: Text(tag.capitalize,style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w500
              ),),
            )),
          ],
        );
}

  Widget statCard(List<Map<String,dynamic>> stats,BuildContext context){
  final theme = Theme.of(context);
  return Wrap(
    spacing: 8.0,
    runSpacing: 8.0,
    children: stats.map((stat) => Container(
      padding: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6.r),
        // color: theme.colorScheme.surfaceContainerHigh,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: Appspacing.sm,
        children: [
          Icon(stat['icon'], size: 16, color: theme.colorScheme.primary),
          Text("${stat['label']}", style: theme.textTheme.bodySmall?.copyWith(
            color: theme.hintColor,
            fontWeight: FontWeight.w600,
          )),
        ],
      ),
    )).toList(),
  );
}

//stats section
  Widget buildLandStats(Propertiesmodel item,BuildContext context){
  
  final List<Map<String,dynamic>> stats = [
    if(item.size!=null){"label": "${NumberFormat("#,###").format(item.size)} ${item.unit?.name}","icon":Symbols.measuring_tape_rounded},
    if(item.landType!=null){"label":"${item.landType?.name}","icon":Symbols.landscape_rounded},
  ];

  return statCard(stats, context);
}

 Widget buildQuarterStats(Propertiesmodel item,BuildContext context){  
  final List<Map<String,dynamic>> stats = [
    if(item.bedrooms!=null){"label":"${item.bedrooms}","icon":Symbols.bed_rounded},
    if(item.bathrooms!=null){"label":"${item.bathrooms}","icon":Symbols.shower_rounded},
    if(item.amenities.contains("Self Contained") == true){"label":"Self-Contained","icon":Symbols.cottage_rounded}
  ];

  return statCard(stats, context);
}

 Widget buildHouseStats(Propertiesmodel item,BuildContext context){
  
  final List<Map<String,dynamic>> stats = [
    if(item.amenities.contains("Self Contained") == true){"label":"Self-contained","icon":Symbols.cottage_rounded},
    {"label":item.bedrooms == 1 ? "Single" : "${item.bedrooms}","icon":Symbols.bed_rounded},
    {"label":"${item.bathrooms}","icon":Symbols.shower_rounded},
    if(item.amenities.contains("Security") == true){"label":"Secure","icon":Symbols.shield_rounded},
  ];

  return statCard(stats, context);
}

 Widget buildHostelStats(Propertiesmodel item,BuildContext context){
  
  final List<Map<String,dynamic>> stats = [
        if(item.amenities.contains("Self Contained")== true){"label":"Self-contained","icon":Symbols.cottage_rounded},
    if(item.roomCapacity != null){"label":item.roomCapacity == 1 ? "Single" : "${item.roomCapacity} Sharing","icon":Symbols.bed_rounded},
        if(item.bathrooms != null){"label":item.bathrooms! == 1 ? "Shared Bath" : "${item.bathrooms} Bath","icon":Symbols.shower_rounded},
    if(item.amenities.contains("Wi-Fi")== true){"icon":Symbols.wifi_rounded , "label":"Wi-fi"},
  ];

  return statCard(stats, context);
}

}
