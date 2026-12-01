import 'dart:io';
import 'package:material_ui/material_ui.dart';
import '../models/analysis.dart';

class ResultScreen extends StatelessWidget {
  final Analysis analysis;
  final String? imagePath;
  const ResultScreen({super.key, required this.analysis, this.imagePath});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Resultado')), body: SafeArea(child: ListView(padding: const EdgeInsets.all(24), children: [
    if (imagePath != null) ClipRRect(borderRadius: BorderRadius.circular(20), child: Image.file(File(imagePath!), height: 240, fit: BoxFit.contain)),
    const SizedBox(height: 16),
    if (analysis.demo) const Card(child: ListTile(leading: Icon(Icons.info_outline), title: Text('Resultado demonstrativo'), subtitle: Text('Categoria fixa de exemplo. A imagem não foi processada pelo modelo de IA.'))),
    const SizedBox(height: 16),
    Text(analysis.label, style: Theme.of(context).textTheme.headlineMedium),
    if (analysis.confidence != null) Text('Confiança: ${(analysis.confidence! * 100).toStringAsFixed(1)}%') else const Text('Confiança indisponível'),
    const SizedBox(height: 24),
    FilledButton(onPressed: () => Navigator.popUntil(context, (route) => route.isFirst), child: const Text('Voltar ao início')),
  ])));
}
