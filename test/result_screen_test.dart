import 'package:agrovision/models/analysis.dart';
import 'package:agrovision/screens/result_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('bloqueia a análise quando a confiança fica abaixo de 70%', (
    tester,
  ) async {
    await tester.pumpWidget(_buildResultScreen(0.69));

    expect(find.text('Imagem incompatível'), findsOneWidget);
    expect(find.text('Lagarta'), findsNothing);
    expect(find.text('Confiança do modelo'), findsNothing);
    expect(find.text('Recomendações de manejo'), findsNothing);
    expect(find.byIcon(Icons.image_not_supported_outlined), findsOneWidget);
    expect(find.byType(FilledButton), findsOneWidget);
  });

  testWidgets('permite a análise quando a confiança é exatamente 70%', (
    tester,
  ) async {
    await tester.pumpWidget(_buildResultScreen(0.70));

    expect(find.text('Imagem incompatível'), findsNothing);
    expect(find.text('Possível presença de praga'), findsOneWidget);
  });
}

Widget _buildResultScreen(double confidence) {
  return MaterialApp(
    home: ResultScreen(
      analysis: Analysis(
        label: 'Lagarta',
        date: DateTime(2026, 12, 1),
        confidence: confidence,
        demo: false,
      ),
    ),
  );
}
