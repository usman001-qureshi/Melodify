import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:melodify/view/constants/app_colors.dart';
import 'package:melodify/view/ui/auth/splash.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Melodify',
      theme: ThemeData(
        textSelectionTheme: TextSelectionThemeData(selectionColor: AppColors.primaryColor.withOpacity(0.30),
          selectionHandleColor: AppColors.primaryColor,
        ),
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryColor),
      ),
      home: SplashScreen(),
    );
  }
}


