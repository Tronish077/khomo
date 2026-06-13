import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:khomo/core/utils/snackbar_service.dart';
import 'package:khomo/core/router/app_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:khomo/shared/widgets/custom_connectivity_banner.dart';
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  Supabase.initialize(
    url:"https://mhupzseuaqadsytgaurc.supabase.co",
    anonKey:"sb_publishable_ZBktfyjGLs-9U_6PwOirqw_u9FDhJ-B",
  );

  runApp(ScreenUtilInit(
    designSize: Size(375, 812),
    child: const ProviderScope(child: MyApp())
    ));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(goRouterProvider);

    return MaterialApp.router(
      scaffoldMessengerKey: SnackbarService.messengerKey,
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      builder: (context, child) {
        return Column(
          children: [
            const CustomConnectivityBanner(),
            if (child != null) Expanded(child: child),
          ],
        );
      },
      theme: FlexThemeData.light(
        textTheme: GoogleFonts.interTextTheme(),
        scheme: FlexScheme.shadBlue,
        useMaterial3: true
      ),
      darkTheme: FlexThemeData.dark(
        textTheme: GoogleFonts.interTextTheme(),
        scheme: FlexScheme.shadBlue,
        useMaterial3: true
      ),
      themeMode: ThemeMode.dark,
      routerConfig: router,
    );
  }
}
