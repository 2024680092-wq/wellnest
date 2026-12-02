
import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'widgets/custom_bottom_nav.dart';

void main() {
  runApp(const WellNestApp());
}

class WellNestApp extends StatelessWidget {
  const WellNestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'WellNest',
      theme: AppTheme.lightTheme,
      home: const CustomBottomNav(),
    );
  }
}
