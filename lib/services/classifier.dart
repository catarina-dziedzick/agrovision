
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;
import 'package:tflite_flutter/tflite_flutter.dart';

import '../models/analysis.dart';

abstract class Classifier {
  Future<Analysis> classify(String imagePath);
}

class TFLiteClassifier implements Classifier {
  static const String _modelPath =
      'assets/models/agrovision_model.tflite';

  static const int _imageSize = 224;

  static const List<String> _labels = [
    'Lagarta',
    'Vaquinha-da-soja',
    'Planta saudável',
  ];

  @override
  Future<Analysis> classify(String imagePath) async {
    final stopwatch = Stopwatch()..start();

    // Carrega o modelo treinado.
    final interpreter = await Interpreter.fromAsset(_modelPath);

    try {
      final inputTensor = interpreter.getInputTensor(0);
      final outputTensor = interpreter.getOutputTensor(0);

      debugPrint('Entrada: ${inputTensor.shape}');
      debugPrint('Tipo de entrada: ${inputTensor.type}');
      debugPrint('Saída: ${outputTensor.shape}');
      debugPrint('Tipo de saída: ${outputTensor.type}');

      // Valida a compatibilidade do modelo.
      if (!listEquals(inputTensor.shape, [1, 224, 224, 3]) ||
          inputTensor.type != TensorType.float32 ||
          !listEquals(outputTensor.shape, [1, 3]) ||
          outputTensor.type != TensorType.float32) {
        throw StateError('Formato do modelo incompatível.');
      }

      // Lê a fotografia selecionada.
      final imageBytes = await File(imagePath).readAsBytes();
      final decodedImage = img.decodeImage(imageBytes);

      if (decodedImage == null) {
        throw Exception('Não foi possível decodificar a imagem.');
      }

      // Corrige a orientação da fotografia.
      final originalImage = img.bakeOrientation(decodedImage);

      // Redimensiona para 224 x 224 pixels.
      final resizedImage = img.copyResize(
        originalImage,
        width: _imageSize,
        height: _imageSize,
        interpolation: img.Interpolation.nearest,
      );

      // Converte a imagem para RGB e normaliza os pixels.
      final input = [
        List.generate(
          _imageSize,
          (y) => List.generate(
            _imageSize,
            (x) {
              final pixel = resizedImage.getPixel(x, y);

              return [
                pixel.rNormalized.toDouble(),
                pixel.gNormalized.toDouble(),
                pixel.bNormalized.toDouble(),
              ];
            },
          ),
        ),
      ];

      // Espaço reservado para as três probabilidades.
      final output = [
        List<double>.filled(_labels.length, 0.0),
      ];

      // Executa a inteligência artificial.
      interpreter.run(input, output);

      final probabilities = output[0];

      if (probabilities.any(
        (value) => !value.isFinite || value < 0 || value > 1,
      )) {
        throw StateError('Saída inválida do modelo.');
      }

      // Identifica a classe com maior probabilidade.
      int predictedIndex = 0;

      for (int i = 1; i < probabilities.length; i++) {
        if (probabilities[i] > probabilities[predictedIndex]) {
          predictedIndex = i;
        }
      }

      stopwatch.stop();

      debugPrint('=== RESULTADO DA IA ===');

      for (int i = 0; i < _labels.length; i++) {
        debugPrint(
          '${_labels[i]}: '
          '${(probabilities[i] * 100).toStringAsFixed(2)}%',
        );
      }

      debugPrint('Classe prevista: ${_labels[predictedIndex]}');
      debugPrint('Tempo total: ${stopwatch.elapsedMilliseconds} ms');

      return Analysis(
        label: _labels[predictedIndex],
        date: DateTime.now(),
        confidence: probabilities[predictedIndex],
        demo: false,
      );
    } finally {
      interpreter.close();
    }
  }
}
