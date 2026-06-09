import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:khomo/core/themes/appspacing.dart';
import 'package:khomo/features/favorites/providers/saves_provider.dart';
import 'package:khomo/shared/presentations/empty_state.dart';
import 'package:khomo/shared/widgets/cards.dart';
import 'package:material_symbols_icons/symbols.dart';

class Favorites extends ConsumerStatefulWidget {
  const Favorites({super.key});

  @override
  ConsumerState<Favorites> createState() => _FavoritesState();
}

class _FavoritesState extends ConsumerState<Favorites> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final favorites = ref.watch(savesProvider);

    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        actions: [
            _buildAction(Icons.search_rounded, (){})
        ],
        title: Text("Saved Properties",style: theme.textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w700,
          letterSpacing: -0.5,
        ),),
      ),
      body: SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: EdgeInsets.all(12.0),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minWidth: constraints.maxWidth,
                minHeight: constraints.maxHeight,
              ),
              child: favorites.when(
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

                  return ListView.separated(
                        physics: NeverScrollableScrollPhysics(),
                        separatorBuilder: (_, _) =>
                            SizedBox(height: Appspacing.lg),
                        shrinkWrap: true,
                        scrollDirection: Axis.vertical,
                        itemCount: saves.length > 1 ? saves.length : 1,
                        itemBuilder: (context, index) {
                          final item = saves[index];
                          return NormalFeedCard(context: context, item: item);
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
                      itemCount: 5,
                      itemBuilder: (context, index) {
                        return dummyNormalCard(context);
                      },
                    )
              )
            ),
          );
        },
      ),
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