import 'package:agrovision/models/analysis.dart';
import 'package:agrovision/screens/history_screen.dart';
import 'package:agrovision/services/history.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('exibe incompatível abaixo de 70% no histórico', (
    tester,
  ) async {
    final service = HistoryService();
    await service.add(_analysis(confidence: 0.69));
    await service.add(_analysis(confidence: 0.70));

    await tester.pumpWidget(const MaterialApp(home: HistoryScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Imagem incompatível'), findsOneWidget);
    expect(find.text('Lagarta'), findsOneWidget);
    expect(find.byIcon(Icons.image_not_supported_outlined), findsOneWidget);
  });
}

Analysis _analysis({required double confidence}) => Analysis(
      label: 'Lagarta',
      date: DateTime(2026, 12, 1),
      confidence: confidence,
      demo: false,
    );
