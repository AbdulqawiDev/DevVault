import 'package:flutter/material.dart';

import '../../features/auth/login_screen.dart';
import '../../features/splash/splash_screen.dart';
import '../../config/routes/app_routes.dart';
import '../../features/auth/register_screen.dart';
import '../../features/auth/forgot_password_screen.dart';
import '../../features/navigation/bottom_navigation_screen.dart';

// DevVault 2
import '../../features/projects_v2/screens/projects_screen_v2.dart';

class AppPages {
  AppPages._();

  static Map<String, WidgetBuilder> routes = {
    AppRoutes.splash: (_) => const SplashScreen(),

    AppRoutes.login: (_) => const LoginScreen(),

    AppRoutes.register: (_) => const RegisterScreen(),

    AppRoutes.forgotPassword: (_) => const ForgotPasswordScreen(),

    AppRoutes.home: (_) => const BottomNavigationScreen(),

    // DevVault 2 Projects
    AppRoutes.projectsV2: (_) => const ProjectsScreenV2(),
  };
}
