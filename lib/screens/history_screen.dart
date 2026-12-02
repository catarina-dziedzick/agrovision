import 'package:material_ui/material_ui.dart';

import '../models/analysis.dart';
import '../services/history.dart';
import 'result_screen.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  final _service = HistoryService();
  late Future<List<Analysis>> _entries = _service.load();

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('Histórico'),
          actions: [
            IconButton(
              tooltip: 'Limpar histórico',
              icon: const Icon(Icons.delete_outline),
              onPressed: () async {
                final confirm = await showDialog<bool>(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Limpar histórico?'),
                    content: const Text(
                      'Todos os registros locais serão apagados.',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context, false),
                        child: const Text('Cancelar'),
                      ),
                      TextButton(
                        onPressed: () => Navigator.pop(context, true),
                        child: const Text('Limpar'),
                      ),
                    ],
                  ),
                );
                if (confirm == true) {
                  await _service.clear();
                  if (mounted) setState(() => _entries = _service.load());
                }
              },
            ),
          ],
        ),
        body: FutureBuilder<List<Analysis>>(
          future: _entries,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return const Center(child: Text('Erro ao carregar histórico.'));
            }
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }

            final entries = snapshot.data!;
            if (entries.isEmpty) {
              return const Center(child: Text('Nenhuma análise registrada.'));
            }

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: entries.length,
              itemBuilder: (context, index) {
                final item = entries[index];
                final date = item.date;
                final confidence = item.confidence;
                final isIncompatible = !item.demo &&
                    confidence != null &&
                    confidence < ResultScreen.confidenceThreshold;
                final title = isIncompatible
                    ? 'Imagem incompatível'
                    : item.label;

                return Card(
                  child: ListTile(
                    leading: Icon(
                      isIncompatible
                          ? Icons.image_not_supported_outlined
                          : Icons.eco_outlined,
                    ),
                    title: Text(title),
                    subtitle: Text(
                      '${date.day.toString().padLeft(2, '0')}/'
                      '${date.month.toString().padLeft(2, '0')}/'
                      '${date.year}'
                      '${item.demo ? ' • Simulação' : ''}',
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ResultScreen(analysis: item),
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
      );
}
