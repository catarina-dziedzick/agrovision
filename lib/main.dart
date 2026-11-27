import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/main_screen.dart';

void main() => runApp(const AgroVisionApp());

class AgroVisionApp extends StatelessWidget {
  const AgroVisionApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'AgroVision',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF286541)), scaffoldBackgroundColor: const Color(0xFFF5F7F2)),
    home: const MainScreen(),
  );
}
