import 'package:material_ui/material_ui.dart';
import 'services/app_theme.dart';
import 'screens/main_screen.dart';
import 'services/model_inspector.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await ModelInspector.inspect();
  } catch (e) {
    debugPrint('Erro ao carregar modelo: $e');
  }

  final themeController = await AppThemeController.load();
  runApp(AgroVisionApp(themeController: themeController));
}

class AgroVisionApp extends StatelessWidget {
  final AppThemeController themeController;

  const AgroVisionApp({super.key, required this.themeController});

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: themeController,
    builder: (context, _) => MaterialApp(
      title: 'AgroVision',
      debugShowCheckedModeBanner: false,
      themeMode: themeController.isDarkMode ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF286541)),
        scaffoldBackgroundColor: const Color(0xFFF5F7F2),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF286541),
          brightness: Brightness.dark,
        ),
      ),
      home: MainScreen(themeController: themeController),
    ),
  );
}