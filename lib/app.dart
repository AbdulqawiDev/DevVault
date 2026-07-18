import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'config/routes/app_pages.dart';
import 'config/routes/app_routes.dart';
import 'config/theme/app_theme.dart';
import 'theme/theme_provider.dart';

class DevVaultApp extends StatelessWidget {
  const DevVaultApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          title: 'DevVault',
          debugShowCheckedModeBanner: false,

          theme: AppTheme.lightTheme,

          darkTheme: AppTheme.darkTheme,

          themeMode: themeProvider.themeMode,

          initialRoute: AppRoutes.splash,

          routes: AppPages.routes,
        );
      },
    );
  }
}
