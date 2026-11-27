import 'package:tflite_flutter/tflite_flutter.dart';

class ModelInspector {
  static Future<void> inspect() async {
    final interpreter = await Interpreter.fromAsset(
      'assets/models/agrovision_model.tflite',
    );

    try {
      print('=== ENTRADAS DO MODELO ===');

      for (final tensor in interpreter.getInputTensors()) {
        print('Nome: ${tensor.name}');
        print('Shape: ${tensor.shape}');
        print('Tipo: ${tensor.type}');
      }

      print('=== SAÍDAS DO MODELO ===');

      for (final tensor in interpreter.getOutputTensors()) {
        print('Nome: ${tensor.name}');
        print('Shape: ${tensor.shape}');
        print('Tipo: ${tensor.type}');
      }
    } finally {
      interpreter.close();
    }
  }
}