import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

import 'app.dart';
import 'features/home/provider/home_provider.dart';
import 'features/projects/provider/project_provider.dart';
import 'features/projects/project_model.dart';
import 'theme/theme_provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'features/auth/auth_controller.dart';
import 'features/profile/user_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'features/profile/providers/profile_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  try {
    final test = await Supabase.instance.client.storage.listBuckets();

    print("SUPABASE CONNECTION OK: $test");
  } catch (e) {
    print("SUPABASE CONNECTION ERROR: $e");
  }

  await Hive.initFlutter();

  Hive.registerAdapter(ProjectModelAdapter());

  await Hive.openBox<ProjectModel>("projects");
  await Supabase.initialize(
    url: 'https://kncyeugsjfytqacbveho.supabase.co',
    anonKey: 'sb_publishable_ARlMnIIRgXvk5D1hMrHUdw_KNeRjJUA',
  );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => HomeProvider()),
        ChangeNotifierProvider(create: (_) => ProjectProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => AuthController()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
        // DevVault 2 Profile
        ChangeNotifierProvider(create: (_) => ProfileProvider()),
      ],
      child: const DevVaultApp(),
    ),
  );
}
