import 'package:flutter/material.dart';

import 'theme/app_colors.dart';
import 'ui/bottom_nav_tab.dart';
import 'ui/main_shell.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Components',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.seed),
        scaffoldBackgroundColor: AppColors.scaffoldBackground,
        useMaterial3: true,
      ),
      home: MainShell(initialIndex: BottomNavTab.home.index),
    );
  }
}
