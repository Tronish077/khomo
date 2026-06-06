import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:khomo/core/Themes/appspacing.dart';
import 'package:khomo/core/constants/testconstants.dart';
import 'package:khomo/features/auth/providers/user_provider.dart';
import 'package:khomo/features/auth/services/auth_service.dart';
import 'package:khomo/features/properties/models/propertiesmodel.dart';
import 'package:khomo/shared/widgets/cards.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';
import 'package:xtools/xtools.dart';

class Homescreen extends ConsumerStatefulWidget {
  const Homescreen({super.key});

  @override
  ConsumerState<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends ConsumerState<Homescreen> {
  final _authService = AuthService();

  final List<Map<String,dynamic>> quickCategories = [
      {"icon":Icons.house_rounded,"title":"House","value":"house"},
      // {"icon":Icons.door_front_door_rounded,"title":"Room","value":"apartment"},
      {"icon":Icons.apartment_rounded,"title":"Hostel","value":"hostel"},
      {"icon":Icons.landscape_rounded,"title":"Land","value":"land"},
      {"icon":Icons.location_city_outlined,"title":"Apartment","value":"apartment"},
    ];

  @override
  Widget build(BuildContext context) {
    final theme =  Theme.of(context);
    final userData = ref.read(userProvider);

    final Propertiesmodel dummyData = Propertiesmodel(
    id: "001",
    imageUrls: [Testconstants.portrait],
    providerId: "001",
    title: "Chinyonga Villa Park Girls Hostel",
    description: "house",
    type: PropertyType.Hostel, price: 120000,
    city: "Blantyre", area: "Kanjedza",
    address: "Magaja zomba",
    // bedrooms: 4,
    // selfContained: false,
    // meals: false,
    // rooms: 3,
    // wifi: true,
    // bathrooms: 2,
    isAvailable: true,
    createdAt: DateTime.now()
    );

    final List<Map<String,dynamic>> actionItems = [
      {"icon":Icons.notifications_rounded,"callback":(){},},
      {"icon":Symbols.logout_rounded,"callback":(){_authService.signOut();}},
    ]; 

    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        leading: userData.when(
          data: (data)=>Padding(
            padding: EdgeInsets.all(8),
            child: XAvatar(
              radius: 18.r,
              name: data!.name, backgroundColor:theme.colorScheme.primary,
              ),
          ), 
          error:(_,_){
            debugPrintStack();
            return XAvatar(

              name: "User",
              );
          },
          loading:()=> XShimmerCircle()
          ),
        title: SvgPicture.asset(
          "assets/logos/khomo.svg",height: 20.h, colorFilter:ColorFilter.mode(
          theme.colorScheme.primary, BlendMode.srcIn),),
        centerTitle: true,
        actions: [
          ...actionItems.asMap().entries.map((entry){
            final item = entry.value;

            return _buildAction(item["icon"], item["callback"]);
          })
        ],
        bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Divider(height: 1,color: theme.colorScheme.surfaceContainerHighest,),
      ),
      ),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsetsGeometry.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: Appspacing.lg,
              children: [
                _buildSearchBox(),
                _buildHeader("Browse by Categories"),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: quickCategories.map((item) => _buildQuickCategory(item)).toList(),
                ),
                SizedBox(height: Appspacing.sm,),
                _buildSectionHeader("Featured",featured: true),
                SizedBox(
                  height: 320.h,
                  child: GridView.builder(
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    itemCount: 4,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 1,
                      mainAxisSpacing: 16.w,
                      childAspectRatio: 1.2,
                      ),
                    itemBuilder:(context, index) {
                      return recommendationCard(dummyData, context);
                    },)
                ),
                SizedBox(height: Appspacing.sm,),
                _buildSectionHeader("Nearby Property"),
                ListView.separated(
                  physics:NeverScrollableScrollPhysics(),
                  separatorBuilder: (_,_)=>SizedBox(height: Appspacing.lg,),
                  shrinkWrap: true,
                  scrollDirection: Axis.vertical,
                  itemCount: 8,
                  itemBuilder:(context, index) {
                    return normalCard(dummyData, context);
                  },),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildQuickCategory(Map<String,dynamic>item){
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: (){
        // Navigato To Explore by category
      },
      child: SizedBox(
        width: 70.w,
        child: Column(
          spacing: Appspacing.sm,
          mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainer,
                  borderRadius: BorderRadius.circular(30.r)
                ),
                child: Icon(item["icon"],color:theme.colorScheme.primary)
                ),
              Text(item["title"],style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600
              ),)
            ],
          ),
      ),
    );
  }

  Widget _buildSectionHeader(String header, {bool? featured = false}){
        final theme = Theme.of(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        featured == true ?
        Row(
          spacing: Appspacing.md,
          children: [
            Icon(Icons.auto_awesome),
            Text(
            header,
            style:theme.textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w600,
            )
          ),
          ],
        )
        :
        Text(
          header,
          style:theme.textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w600,
          )
        ),
        GestureDetector(
          onTap: (){},
          child: Text(
            "See all",style: theme.textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w600,
              color: theme.colorScheme.primary
            ),),
        )
      ],
    );
  }

  Widget _buildHeader(String text){
    final theme = Theme.of(context);

    return Text(
      text,
      style:theme.textTheme.bodyMedium?.copyWith(
        fontWeight: FontWeight.w600,
        color: theme.hintColor
      )
      );
  }

  Widget _buildSearchBox(){
    final theme = Theme.of(context);

    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: theme.colorScheme.surfaceContainerHighest),
        borderRadius: BorderRadius.circular(8)
      ),
      child: Row(
        spacing: 8.w,
        children: [
          Icon(Symbols.search_rounded,color: theme.hintColor),
          Text("Search Properties, Rooms, Hostels etc...",style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.hintColor
          ),)
        ],
      ),
    );
  }

  Widget _buildAction(IconData icon, VoidCallback onPressed){
    final theme = Theme.of(context);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Container(
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainer,
                borderRadius: BorderRadius.circular(30.r)
              ),
              child: IconButton(onPressed: onPressed, icon: Icon(icon))
          ),
    );
  }
}