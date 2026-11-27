import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../services/classifier.dart';
import '../services/history.dart';
import 'result_screen.dart';

class CaptureScreen extends StatefulWidget {
  const CaptureScreen({super.key});
  @override
  State<CaptureScreen> createState() => _CaptureScreenState();
}
class _CaptureScreenState extends State<CaptureScreen> {
  XFile? _image;
  bool _busy = false;
  final _picker = ImagePicker();
  final Classifier _classifier = DemoClassifier();
  Future<void> _pick(ImageSource source) async {
    try {
      final photo = await _picker.pickImage(source: source, maxWidth: 1600);
      if (mounted && photo != null) setState(() => _image = photo);
    } catch (e) { if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Não foi possível acessar a imagem. Verifique as permissões.'))); }
  }
  Future<void> _analyze() async {
    final photo = _image;
    if (photo == null || _busy) return;
    setState(() => _busy = true);
    try {
      final result = await _classifier.classify(photo.path);
      await HistoryService().add(result);
      if (!mounted) return;
      await Navigator.push(context, MaterialPageRoute(builder: (_) => ResultScreen(analysis: result, imagePath: photo.path)));
    } catch (e) { if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Não foi possível concluir a análise.'))); }
    finally { if (mounted) setState(() => _busy = false); }
  }
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Nova análise')), body: SafeArea(child: ListView(padding: const EdgeInsets.all(24), children: [
    const Text('Fotografe ou selecione uma imagem da planta ou inseto.', style: TextStyle(fontSize: 17)), const SizedBox(height: 20),
    ClipRRect(borderRadius: BorderRadius.circular(20), child: Container(height: 260, color: const Color(0xFFE1EBDF), child: _image == null ? const Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.add_photo_alternate_outlined, size: 64), SizedBox(height: 12), Text('Nenhuma imagem selecionada')]) : Image.file(File(_image!.path), fit: BoxFit.contain))),
    const SizedBox(height: 20),
    FilledButton.icon(onPressed: _busy ? null : () => _pick(ImageSource.camera), icon: const Icon(Icons.camera_alt_outlined), label: const Text('Tirar foto')),
    OutlinedButton.icon(onPressed: _busy ? null : () => _pick(ImageSource.gallery), icon: const Icon(Icons.photo_library_outlined), label: const Text('Abrir galeria')),
    const SizedBox(height: 20),
    FilledButton(onPressed: _image == null || _busy ? null : _analyze, child: Text(_busy ? 'Processando...' : 'Simular análise')),
    const Text('Simulação: a imagem não será classificada pela IA.', textAlign: TextAlign.center),
  ])));
}
