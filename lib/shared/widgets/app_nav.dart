import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:khomo/core/Themes/appspacing.dart';
import 'package:khomo/features/properties/presentation/post_screen.dart';
import 'package:khomo/features/favorites/presentation/favorites.dart';
import 'package:khomo/shared/presentations/home.dart';
import 'package:khomo/shared/providers/tab_notifier.dart';

class AppNav extends ConsumerStatefulWidget {
  const AppNav({super.key});

  @override
  ConsumerState<AppNav> createState() => _ProducerNavState();
}

class _ProducerNavState extends ConsumerState<AppNav> {
  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    final currentTab = ref.read(tabProvider);
    final navItems = [
      {"title": "Explore", "icon": Icons.travel_explore_rounded},
      {"title": "Post", "icon": Icons.add_rounded},
      {"title": "Saves", "icon": Icons.favorite_rounded},
      {"title": "Profile", "icon": Icons.person_rounded},
    ];
    
    final appPages = [
      Homescreen(),
      Postscreen(),
      Favorites(),
      Homescreen()
    ];

    return Scaffold(
      bottomNavigationBar: SafeArea(
        child: Container(
          margin: EdgeInsetsGeometry.symmetric(vertical: 12, horizontal: 12),
          decoration: BoxDecoration(
            border: Border.all(color: Theme.of(context).colorScheme.surfaceContainerHighest),
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(30.r),
          ),
          padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 12.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: navItems.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;
        
              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedTab = index;
                  });
        
                  if(selectedTab == 1){
                      context.push("/createPost");
                    return;
                  }
        
                  setState(() {
                    ref.read(tabProvider.notifier).changeTab(index);
                  });
        
                },
                child: _buildNavItem(item, currentTab == index, () {}),
              );
            }).toList(),
          ),
        ),
      ),
      body:appPages[currentTab]
    );
  }

  Widget _buildNavItem(
    Map<String, dynamic> item,
    bool isActive,
    VoidCallback cb,
  ) {
    final theme = Theme.of(context);

    return AnimatedContainer(
      duration: Duration(milliseconds: 100),
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isActive ? theme.colorScheme.primary : Colors.transparent,
        borderRadius: BorderRadius.circular(30.r),
      ),
      child: Row(
        spacing: Appspacing.sm,
        children: [
          Icon(
            item["icon"],
            color: isActive
                ? theme.colorScheme.onPrimary
                : theme.colorScheme.primary,
          ),
          isActive
              ? Text(
                  item["title"],
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onPrimary,
                    fontWeight: isActive ? FontWeight.w700 : FontWeight.w600,
                  ),
                )
              : const SizedBox.shrink(),
        ],
      ),
    );
  }
}
