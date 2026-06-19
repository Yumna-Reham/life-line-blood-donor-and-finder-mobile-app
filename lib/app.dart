import 'package:flutter/material.dart';

import 'constants/colors.dart';
import 'routes/app_routes.dart';
import 'screens/splash/splash_screen.dart';

class AppTheme {
  static final ValueNotifier<ThemeMode> modeNotifier = ValueNotifier(ThemeMode.light);
}

class BloodDonorApp extends StatelessWidget {
  const BloodDonorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: AppTheme.modeNotifier,
      builder: (context, mode, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'LifeLine Blood App',
          theme: ThemeData(
            scaffoldBackgroundColor: AppColors.backgroundColor,
            primaryColor: AppColors.primaryColor,
            colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.red).copyWith(
              secondary: AppColors.secondaryColor,
            ),
            appBarTheme: const AppBarTheme(
              backgroundColor: AppColors.primaryColor,
              foregroundColor: Colors.white,
              elevation: 0,
            ),
            elevatedButtonTheme: ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),
          darkTheme: ThemeData.dark().copyWith(
            scaffoldBackgroundColor: const Color(0xFF121212),
            primaryColor: AppColors.primaryColor,
            appBarTheme: const AppBarTheme(
              backgroundColor: Color(0xFF1E1E1E),
              foregroundColor: Colors.white,
              elevation: 0,
            ),
          ),
          themeMode: mode,
          routes: AppRoutes.routes,
          home: const SplashScreen(),
        );
      },
    );
  }
}
