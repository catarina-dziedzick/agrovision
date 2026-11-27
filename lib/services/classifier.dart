import '../models/analysis.dart';

// Substituir esta implementação pelo serviço TensorFlow Lite no futuro.
abstract class Classifier {
  Future<Analysis> classify(String imagePath);
}

class DemoClassifier implements Classifier {
  @override
  Future<Analysis> classify(String imagePath) async => Analysis(
    label: 'Lagarta (exemplo)', date: DateTime.now(), demo: true,
  );
}
