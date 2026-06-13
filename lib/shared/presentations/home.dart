import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:khomo/core/Themes/appspacing.dart';
import 'package:khomo/features/auth/providers/user_provider.dart';
import 'package:khomo/features/auth/services/auth_service.dart';
import 'package:khomo/features/properties/providers/featured_provider.dart';
import 'package:khomo/features/properties/providers/property_provider.dart';
import 'package:khomo/shared/presentations/empty_state.dart';
import 'package:khomo/shared/widgets/big_feed_card.dart';
import 'package:khomo/shared/widgets/cards.dart';
import 'package:khomo/shared/widgets/normal_feed_card.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';
import 'package:xtools/xtools.dart';

class Homescreen extends ConsumerStatefulWidget {
  const Homescreen({super.key});

  @override
  ConsumerState<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends ConsumerState<Homescreen> {
  final _authService = AuthService();
  final _customwidgets = CustomWidgets();

  final List<Map<String, dynamic>> quickCategories = [
    {"icon": Icons.house_rounded, "title": "House", "value": "house"},
    // {"icon":Icons.door_front_door_rounded,"title":"Room","value":"apartment"},
    {"icon": Icons.hotel_rounded, "title": "Hostel", "value": "hostel"},
    {"icon": Icons.landscape_rounded, "title": "Land", "value": "land"},
    {
      "icon": Icons.door_front_door_rounded,
      "title": "Quarters",
      "value": "quarters",
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    //userdataProvider
    final userData = ref.read(userProvider);

    //propertyProvider
    final properties = ref.watch(propertyProvider);
    final featured = ref.watch(featuredListingsProvider);

    final List<Map<String, dynamic>> actionItems = [
      {"icon": Icons.notifications_rounded, "callback": () {}},
      {
        "icon": Symbols.logout_rounded,
        "callback": () {
          _authService.signOut(ref);
        },
      },
    ];

    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        leading: userData.when(
          data: (data) => Padding(
            padding: EdgeInsets.all(8),
            child: XAvatar(
              radius: 18.r,
              name: data!.name,
              backgroundColor: theme.colorScheme.primary,
            ),
          ),
          error: (_, _) {
            debugPrintStack();
            return XAvatar(name: "User");
          },
          loading: () => XShimmerCircle(),
        ),
        title: SvgPicture.asset(
          "assets/logos/khomo.svg",
          height: 20.h,
          colorFilter: ColorFilter.mode(
            theme.colorScheme.primary,
            BlendMode.srcIn,
          ),
        ),
        centerTitle: true,
        actions: [
          ...actionItems.asMap().entries.map((entry) {
            final item = entry.value;

            return _buildAction(item["icon"], item["callback"]);
          }),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Divider(
            height: 1,
            color: theme.colorScheme.surfaceContainerHighest,
          ),
        ),
      ),
      body: RefreshIndicator(
        backgroundColor: theme.colorScheme.surfaceContainerHigh,
        onRefresh: (){
          ref.read(featuredListingsProvider.notifier).refresh();
          return ref.read(propertyProvider.notifier).refresh();
        },
        child: SingleChildScrollView(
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
                    children: quickCategories
                        .map((item) => _buildQuickCategory(item))
                        .toList(),
                  ),
                  SizedBox(height: Appspacing.sm),
                  _buildSectionHeader("Featured", icon: Icons.auto_awesome_rounded),
                  //FEATURED CARDS
                  featured.when(
                    skipLoadingOnRefresh: false,
                    data: (data) {
                      if (data.isEmpty) {
                        return EmptyState(
                          icon: Symbols.kid_star_rounded,
                          title: "Nothing featured yet",
                          subtitle:"Check back later for highlighted properties.",
                        );
                      }

                      return SizedBox(
                        height: MediaQuery.sizeOf(context).width * 0.82,
                        child: GridView.builder(
                          shrinkWrap: true,
                          scrollDirection: Axis.horizontal,
                          itemCount: data.length > 1 ? data.length : 1,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 1,
                                mainAxisSpacing: 16.w,
                                childAspectRatio: 1.1,
                              ),
                          itemBuilder: (context, index) {
                            final item = data[index];
                            return BigFeedCard(item: item);
                          },
                        ),
                      );
                    },
                    error: (error, stackTrace) {
                      // debugPrintStack();
                      return const EmptyState(
                        icon: Icons.wifi_off_rounded,
                        actionButton: true,
                        title: "Check your Connection",
                        subtitle: "Please check your network and refresh the screen"
                        );
                    },
                    loading: () => SizedBox(
                      height: 335.h,
                      child: GridView.builder(
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        itemCount: 4,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 1,
                          mainAxisSpacing: 16.w,
                          childAspectRatio: 1.1,
                        ),
                        itemBuilder: (context, index) {
                          return _customwidgets.dummyRecommendationCard(context);
                        },
                      ),
                    ),
                  ),
                  
                  //NEARBY CARDS(V2)
                  // SizedBox(height: Appspacing.sm),
                  // _buildSectionHeader("Nearby",icon: Symbols.explore_nearby_rounded),
                  // properties.when(
                  //   skipLoadingOnRefresh: false,
                  //   data: (data) {
                  //     if (data.isEmpty) {
                  //       return EmptyState(
                  //         icon: Symbols.location_on_rounded,
                  //         title: "No properties available yet",
                  //         actionButton: true,
                  //         subtitle:
                  //             "Be the first to post a property in your area.",
                  //       );
                  //     }
                  //     return ListView.separated(
                  //       physics: NeverScrollableScrollPhysics(),
                  //       separatorBuilder: (_, _) =>
                  //           SizedBox(height: Appspacing.lg),
                  //       shrinkWrap: true,
                  //       scrollDirection: Axis.vertical,
                  //       itemCount: data.length > 1 ? data.length : 1,
                  //       itemBuilder: (context, index) {
                  //         final item = data[index];
                  //         return normalCard(item, context);
                  //       },
                  //     );
                  //   },
                  //   error: (_, _) {
                  //     return Text("No data");
                  //   },
                  //   loading: () => ListView.separated(
                  //     physics: NeverScrollableScrollPhysics(),
                  //     separatorBuilder: (_, _) =>
                  //         SizedBox(height: Appspacing.lg),
                  //     shrinkWrap: true,
                  //     scrollDirection: Axis.vertical,
                  //     itemCount: 6,
                  //     itemBuilder: (context, index) {
                  //       return dummyNormalCard(context);
                  //     },
                  //   ),
                  // ),
                  
                  
                  //PROPERTIES FEED
                  SizedBox(height: Appspacing.sm,),
                  _buildSectionHeader("Explore",icon: Icons.travel_explore_rounded),
                  properties.when(
                    skipLoadingOnRefresh: false,
                    data: (data) {

                      //FEED IS EMPTY
                      if (data.isEmpty) {
                        return EmptyState(
                          icon: Symbols.house_rounded,
                          title: "Nothing to explore yet",
                          subtitle:"New property listings will show up here as they're posted.",
                        );
                      }

                      //FEED HAS DATA
                      return ListView.separated(
                        physics: NeverScrollableScrollPhysics(),
                        separatorBuilder: (_, _) =>
                            SizedBox(height: Appspacing.lg),
                        shrinkWrap: true,
                        scrollDirection: Axis.vertical,
                        itemCount: data.length > 1 ? data.length : 1,
                        itemBuilder: (context, index) {
                          final item = data[index];
                          return NormalFeedCard( item: item);
                        },
                      );
                    },
                    error: (_, _) {
                      return const EmptyState(
                        icon: Icons.wifi_off_rounded,
                        title: "Check your Connection",
                        subtitle: "Please check your network and refresh the screen",
                        );
                    },
                    loading: () => ListView.separated(
                      physics: NeverScrollableScrollPhysics(),
                      separatorBuilder: (_, _) =>
                          SizedBox(height: Appspacing.lg),
                      shrinkWrap: true,
                      scrollDirection: Axis.vertical,
                      itemCount: 6,
                      itemBuilder: (context, index) {
                        return _customwidgets.dummyNormalCard(context);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildQuickCategory(Map<String, dynamic> item) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: () {
        // Navigat To Explore by category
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
                borderRadius: BorderRadius.circular(30.r),
              ),
              child: Icon(item["icon"], color: theme.colorScheme.primary),
            ),
            Text(
              item["title"],
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String header, {IconData? icon}) {
    final theme = Theme.of(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        icon != null
            ? Row(
                spacing: Appspacing.md,
                children: [
                  Icon(icon),
                  Text(
                    header,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              )
            : Text(
                header,
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
        GestureDetector(
          onTap: () {},
          child: Text(
            "See all",
            style: theme.textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w600,
              color: theme.colorScheme.primary,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeader(String text) {
    final theme = Theme.of(context);

    return Text(
      text,
      style: theme.textTheme.bodyMedium?.copyWith(
        fontWeight: FontWeight.w600,
        color: theme.hintColor,
      ),
    );
  }

  Widget _buildSearchBox() {
    final theme = Theme.of(context);

    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: theme.colorScheme.surfaceContainerHighest),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        spacing: 8.w,
        children: [
          Icon(Symbols.search_rounded, color: theme.hintColor),
          Text(
            "Search Properties, Cities, or areas ...",
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.hintColor),
          ),
        ],
      ),
    );
  }

  Widget _buildAction(IconData icon, VoidCallback onPressed) {
    final theme = Theme.of(context);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Container(
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainer,
          borderRadius: BorderRadius.circular(30.r),
        ),
        child: IconButton(onPressed: onPressed, icon: Icon(icon)),
      ),
    );
  }
}
