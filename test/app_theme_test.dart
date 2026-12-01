import 'package:agrovision/main.dart';
import 'package:agrovision/services/app_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('salva e restaura a preferência de modo escuro', () async {
    final controller = await AppThemeController.load();
    expect(controller.isDarkMode, isFalse);

    await controller.setDarkMode(true);
    final restoredController = await AppThemeController.load();

    expect(restoredController.isDarkMode, isTrue);
    controller.dispose();
    restoredController.dispose();
  });

  testWidgets('altera o tema do aplicativo pelas configurações', (
    tester,
  ) async {
    final controller = await AppThemeController.load();
    await tester.pumpWidget(AgroVisionApp(themeController: controller));

    await tester.tap(find.byIcon(Icons.settings_outlined));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(SwitchListTile));
    await tester.pumpAndSettle();

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.dark);
    expect(controller.isDarkMode, isTrue);

    final restoredController = await AppThemeController.load();
    expect(restoredController.isDarkMode, isTrue);
    controller.dispose();
    restoredController.dispose();
  });
}
