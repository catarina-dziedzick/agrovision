
import 'package:flutter_test/flutter_test.dart';
import 'package:agrovision/models/analysis.dart';

void main() {
  group('Modelo Analysis', () {
    test('Deve armazenar o resultado da classificação', () {
      final analysis = Analysis(
        label: 'Lagarta',
        date: DateTime(2026, 12, 1),
        confidence: 0.85,
        demo: false,
      );

      expect(analysis.label, 'Lagarta');
      expect(analysis.confidence, 0.85);
      expect(analysis.demo, false);
    });

    test('Deve converter uma análise para JSON', () {
      final analysis = Analysis(
        label: 'Planta saudável',
        date: DateTime(2026, 12, 1),
        confidence: 0.92,
        demo: false,
      );

      final json = analysis.toJson();

      expect(json['label'], 'Planta saudável');
      expect(json['confidence'], 0.92);
      expect(json['demo'], false);
    });

    test('Deve recuperar uma análise a partir do JSON', () {
      final analysis = Analysis.fromJson({
        'label': 'Vaquinha-da-soja',
        'date': '2026-12-01T00:00:00.000',
        'confidence': 0.78,
        'demo': false,
      });

      expect(analysis.label, 'Vaquinha-da-soja');
      expect(analysis.confidence, 0.78);
      expect(analysis.demo, false);
      expect(analysis.date, DateTime(2026, 12, 1));
    });
  });
}