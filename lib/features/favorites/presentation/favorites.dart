import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:khomo/core/themes/appspacing.dart';
import 'package:khomo/features/favorites/providers/saves_provider.dart';
import 'package:khomo/features/properties/models/propertiesmodel.dart';
import 'package:khomo/shared/presentations/empty_state.dart';
import 'package:khomo/shared/widgets/cards.dart';
import 'package:khomo/shared/widgets/normal_feed_card.dart';
import 'package:material_symbols_icons/symbols.dart';

class Favorites extends ConsumerStatefulWidget {
  const Favorites({super.key});

  @override
  ConsumerState<Favorites> createState() => _FavoritesState();
}

class _FavoritesState extends ConsumerState<Favorites> {
  final _customwidgets = CustomWidgets();
  String selectedFilter = "";
  final List<Map<String,dynamic>> filterChips = [
    {"label":"house"},{"label":"land"},{"label":"quarters"},{"label":"hostel"}
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final favorites = ref.watch(savesProvider);

    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        title: Text("Saved Properties",style: theme.textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w700,
          letterSpacing: -0.5,
        ),),
        bottom:PreferredSize(
          preferredSize: Size.fromHeight(35.h),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: selectedFilter != "" ?
              Row(
                mainAxisSize: MainAxisSize.max,
                spacing: Appspacing.md,
                  children: [
                    InkWell(
                      onTap:()=>setState(()=>selectedFilter = ""),
                      child: Icon(Icons.cancel,size:22,color: theme.colorScheme.primary,),
                    ),
                    _buildFilterChip({"label":selectedFilter.capitalize},true,(){}, context)
                  ],
                ):
             Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: Appspacing.md,
              children: [
                const SizedBox.shrink(),
                ...filterChips.map((filter)=>Expanded(child: _buildFilterChip(
                  filter,
                  selectedFilter == filter["label"],
                  ()=>setState(() {
                    selectedFilter = filter["label"];
                  }),
                  context)))
              ],
            ),
          ),
        ) ,
      ),
      body: SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          return RefreshIndicator(
            onRefresh: () => ref.read(savesProvider.notifier).refresh(),
            child: SingleChildScrollView(
              padding: EdgeInsets.all(12.0),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minWidth: constraints.maxWidth,
                  minHeight: constraints.maxHeight,
                ),
                child: favorites.when(
                  skipLoadingOnRefresh: false,
                  data: (saves){
                    if(saves.isEmpty){
                      return Center(
                        child: EmptyState(
                          icon: Symbols.heart_broken_rounded,
                          disableBackground: true,
                          iconSize: 40.h,
                          title: "No saved properties yet",
                          subtitle: "Tap the heart icon on any property to save it here.",
                        ),
                      );
                    }

                    List<Propertiesmodel> filtered  = saves;

                    if(selectedFilter != ""){
                      filtered = saves.where((save)=> save.type.name == selectedFilter).toList();
                    }

                    if(filtered.isEmpty){
                      return Center(
                        child: EmptyState(
                          disableBackground: true,
                          iconSize: 40,
                          icon: Symbols.search_off_rounded,
                          title: "No matching properties",
                          subtitle: "Try another filter to find saved properties."),
                      );
                    }
            
                    return ListView.separated(
                          physics: NeverScrollableScrollPhysics(),
                          separatorBuilder: (_, _) =>
                              SizedBox(height: Appspacing.lg),
                          shrinkWrap: true,
                          scrollDirection: Axis.vertical,
                          itemCount: filtered.length > 1 ? filtered.length : 1,
                          itemBuilder: (context, index) {
                            final item = filtered[index];
                            return NormalFeedCard(item: item);
                          },
                        );
                  },
                  error:(_,_)=>const Text("An error Occured"),
                  loading: ()=>ListView.separated(
                        physics: NeverScrollableScrollPhysics(),
                        separatorBuilder: (_, _) =>
                            SizedBox(height: Appspacing.lg),
                        shrinkWrap: true,
                        scrollDirection: Axis.vertical,
                        itemCount: 4,
                        itemBuilder: (context, index) {
                          return _customwidgets.dummyNormalCard(context);
                        },
                      )
                )
              ),
            ),
          );
        },
      ),
    ),
    );
  }

  Widget _buildFilterChip(Map<String,dynamic> stat,bool selected ,void Function() cb,BuildContext context){
    final label = stat["label"];
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: cb,
      child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: selected
                ? theme.colorScheme.primary.withValues(alpha: 0.08)
                : theme.colorScheme.surfaceContainer,
            border: Border.all(
              color: selected ? theme.colorScheme.primary : theme.colorScheme.surfaceContainerHigh,
              width: 1.5,
            ),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Center(
            child: Text(
              label.toString().capitalize,
              style: theme.textTheme.bodySmall?.copyWith(
                color: selected ? theme.colorScheme.primary : theme.colorScheme.onSurface,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
          ),
        ),
    );
  }

}