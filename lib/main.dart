import 'dart:ui' show PointerDeviceKind;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vit_bhopal_mess/models/map.dart';
import 'package:vit_bhopal_mess/provider/canteen_view_model.dart';
import 'package:vit_bhopal_mess/provider/mess_provider.dart';
import '/provider/theme_provider.dart';
import '/screens/home_screen.dart';
import '/screens/welcome.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (!kIsWeb) {
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  }

  final themeProvider = ThemeProvider();
  await themeProvider.initializeTheme();

  final messProvider = MessProvider();
  await messProvider.loadSelectedMess();

  final prefs = await SharedPreferences.getInstance();
  final isFirstLaunch = prefs.getBool('firstLaunch') ?? true;
  if (isFirstLaunch) {
    await prefs.setBool('firstLaunch', false);
  }

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<ThemeProvider>.value(value: themeProvider),
        ChangeNotifierProvider<MessProvider>.value(value: messProvider),
        ChangeNotifierProvider<CanteenViewModel>(
          create: (_) => CanteenViewModel(catalogItems: items),
        ),
        ChangeNotifierProvider<MayuriViewModel>(
          create: (_) => MayuriViewModel(catalogItems: itemsM),
        ),
        ChangeNotifierProvider<UnderBellyViewModel>(
          create: (_) => UnderBellyViewModel(catalogItems: itemsUB),
        ),
      ],
      child: MyApp(isFirstLaunch: isFirstLaunch),
    ),
  );
}

class AppScrollBehavior extends MaterialScrollBehavior {
  const AppScrollBehavior();

  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
        PointerDeviceKind.trackpad,
        PointerDeviceKind.stylus,
      };
}

class MyApp extends StatelessWidget {
  final bool isFirstLaunch;

  const MyApp({super.key, required this.isFirstLaunch});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          scrollBehavior: const AppScrollBehavior(),
          theme: themeProvider.lightThemeData,
          darkTheme: themeProvider.darkThemeData,
          themeMode: themeProvider.themeMode,
          title: 'VIT Bhopal Mess',
          builder: (context, child) {
            final size = MediaQuery.sizeOf(context);
            if (size.width < 10 || size.height < 10) {
              return const SizedBox.shrink();
            }
            return child ?? const SizedBox.shrink();
          },
          home: isFirstLaunch ? const Welcome() : const HomeScreen(),
        );
      },
    );
  }
}
