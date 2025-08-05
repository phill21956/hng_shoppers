import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hng_shoppers/constants/colors.dart';
import 'package:hng_shoppers/constants/shared_pref.dart';
import 'package:hng_shoppers/providers/theme_provider.dart';
import 'package:hng_shoppers/views/splash_screen.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
   await PrefUtils.initialize();
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode,
      home: const SplashScreen(),
    );
  }
}
