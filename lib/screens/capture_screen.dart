
import 'dart:io';

import 'package:material_ui/material_ui.dart';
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

  final Classifier _classifier = TFLiteClassifier();

  Future<void> _pick(ImageSource source) async {
    try {
      final photo = await _picker.pickImage(
        source: source,
        maxWidth: 1600,
      );

      if (mounted && photo != null) {
        setState(() => _image = photo);
      }
    } catch (e) {
      debugPrint('Erro ao acessar imagem: $e');

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Não foi possível acessar a imagem.',
            ),
          ),
        );
      }
    }
  }

  Future<void> _analyze() async {
    final photo = _image;

    if (photo == null || _busy) return;

    setState(() => _busy = true);

    try {
      final result = await _classifier.classify(photo.path);

      await HistoryService().add(result);

      if (!mounted) return;

      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ResultScreen(
            analysis: result,
            imagePath: photo.path,
          ),
        ),
      );
    } catch (e, stackTrace) {
      debugPrint('Erro na classificação: $e');
      debugPrintStack(stackTrace: stackTrace);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Não foi possível concluir a análise.',
            ),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Escanear plantação'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const Text(
              'Fotografe ou selecione uma imagem da planta.',
              style: TextStyle(fontSize: 17),
            ),

            const SizedBox(height: 20),

            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Container(
                height: 260,
                color: const Color(0xFFE1EBDF),
                child: _image == null
                    ? const Column(
                        mainAxisAlignment:
                            MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.add_photo_alternate_outlined,
                            size: 64,
                          ),
                          SizedBox(height: 12),
                          Text('Nenhuma imagem selecionada'),
                        ],
                      )
                    : Image.file(
                        File(_image!.path),
                        fit: BoxFit.contain,
                      ),
              ),
            ),

            const SizedBox(height: 20),

            FilledButton.icon(
              onPressed: _busy
                  ? null
                  : () => _pick(ImageSource.camera),
              icon: const Icon(Icons.camera_alt_outlined),
              label: const Text('Tirar foto'),
            ),

            OutlinedButton.icon(
              onPressed: _busy
                  ? null
                  : () => _pick(ImageSource.gallery),
              icon: const Icon(Icons.photo_library_outlined),
              label: const Text('Abrir galeria'),
            ),

            const SizedBox(height: 20),

            FilledButton.icon(
              onPressed: _image == null || _busy
                  ? null
                  : _analyze,
              icon: _busy
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                      ),
                    )
                  : const Icon(Icons.document_scanner_outlined),
              label: Text(
                _busy
                    ? 'Analisando imagem...'
                    : 'Analisar imagem',
              ),
            ),

            const SizedBox(height: 16),

            const Card(
              child: ListTile(
                leading: Icon(Icons.lightbulb_outline),
                title: Text('Dicas para análise'),
                subtitle: Text(
                  'Utilize imagens bem iluminadas, '
                  'nítidas e próximas da folha de soja.',
                ),
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'A análise é realizada localmente '
              'por inteligência artificial.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}