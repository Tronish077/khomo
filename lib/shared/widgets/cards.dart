import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:khomo/core/Themes/appspacing.dart';
import 'package:khomo/features/properties/models/propertiesmodel.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';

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
                    height: 170.h,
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
                item.imageUrls[0],
                height: 180,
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

Widget normalCard(Propertiesmodel item, BuildContext context){
  final theme = Theme.of(context);

  return Container(
    width: double.infinity,
    padding: EdgeInsets.all(8.0),
    decoration: BoxDecoration(
      color: theme.cardColor,
      border: Border.all(color: theme.colorScheme.surfaceContainer,width: 1.5),
      borderRadius: BorderRadius.circular(8.r)
    ),
    child: Row(
      spacing: Appspacing.md,
      children: [
        Stack(
          children: [
            SizedBox(
              width: 100.w,
              height: 100.h,
              child: ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(8.0),
                child: Image.network(
                  errorBuilder: (context, error, stackTrace) => Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Symbols.broken_image_rounded),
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
                  item.imageUrls[0],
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
                    Symbols.favorite_border_rounded,
                    size: 18,
                    color: theme.colorScheme.primary,),
                  )
                ),
              )
          ],
        ),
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

//HELPERS 
Widget chooseStats(Propertiesmodel item,BuildContext context){
  switch (item.type.name){
    case "Hostel":
      return _buildHostelStats(item, context);

    case "House":
      return _buildHouseStats(item, context);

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
        Icon(Icons.location_pin,size: 16,color: theme.hintColor),
        Text("${item.city}, ${item.area}",style: theme.textTheme.bodyMedium?.copyWith(
          overflow: TextOverflow.ellipsis,
          color: theme.hintColor
        ),)
      ],
    );
}

Widget _buildPrice(Propertiesmodel item, BuildContext context){
  final theme = Theme.of(context);
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: "MWK ${NumberFormat("#,###").format(item.price)}",
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.bold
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
      );
}

Widget _buildTitle(Propertiesmodel item,BuildContext context){
  final theme = Theme.of(context);
  return Text(
      maxLines: 1,
      item.title,style: theme.textTheme.bodyLarge?.copyWith(
      fontWeight: FontWeight.w700,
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
            //availability
            Text(item.isAvailable? "Available" : "Occupied",
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.hintColor,
                fontWeight: FontWeight.w500
              ),)
          ],
        );
}

 Widget _buildQuarterStats(Propertiesmodel item,BuildContext context){
  final theme = Theme.of(context);
  
  final List<Map<String,dynamic>> stats = [
    if(item.rooms!=null){"label":item.rooms == 1 ?"Single room":"${item.rooms} room(s)","icon":Symbols.door_front_rounded},
    {"label":item.selfContained == true ?"Self-Contained":"Outside Bath","icon":Symbols.shower_rounded}
  ];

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

 Widget _buildHouseStats(Propertiesmodel item,BuildContext context){
  final theme = Theme.of(context);
  
  final List<Map<String,dynamic>> stats = [
    {"label":item.bedrooms == 1 ? "Single" : "${item.bedrooms} Bed","icon":Symbols.bed_rounded},
    {"label":item.selfContained == true ? "Self-contained" : "Outside Bath","icon":Symbols.shower_rounded},
  ];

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

 Widget _buildHostelStats(Propertiesmodel item,BuildContext context){
  final theme = Theme.of(context);
  
  final List<Map<String,dynamic>> stats = [
    {"label":item.bedrooms == 1 ? "Single" : "${item.bedrooms} Sharing","icon":Symbols.bed_rounded},
    // if(item.selfContained == true){"label":"Contained","icon":Symbols.shower_rounded},
    if(item.wifi== true){"icon":Symbols.wifi_rounded , "label":"Wi-fi"},
    if(item.meals == true){"label":item.meals == true ? "Meals" : null  ,"icon":Symbols.fork_spoon_rounded}
  ];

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