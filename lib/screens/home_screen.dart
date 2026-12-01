import 'package:material_ui/material_ui.dart';
import 'capture_screen.dart';
import 'history_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('AgroVision'), leading: const Icon(Icons.eco_outlined)),
    body: SafeArea(child: ListView(padding: const EdgeInsets.all(24), children: [
      Container(padding: const EdgeInsets.all(28), decoration: BoxDecoration(color: const Color(0xFF205C39), borderRadius: BorderRadius.circular(24)), child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(Icons.spa_outlined, size: 64, color: Colors.white), SizedBox(height: 24),
        Text('Cuide da sua lavoura', style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.white)), SizedBox(height: 12),
        Text('Tecnologia para apoiar a identificação de pragas na cultura da soja.', style: TextStyle(color: Colors.white, fontSize: 16)),
      ])),
      const SizedBox(height: 24),
      FilledButton.icon(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CaptureScreen())), icon: const Icon(Icons.camera_alt_outlined), label: const Text('Nova análise'), style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(56))),
      const SizedBox(height: 12),
      OutlinedButton.icon(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HistoryScreen())), icon: const Icon(Icons.history), label: const Text('Histórico de análises'), style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(56))),
      const SizedBox(height: 24),
      const Card(child: Padding(padding: EdgeInsets.all(16), child: ListTile(leading: Icon(Icons.info_outline), title: Text('Inteligência artificial em aprimoramento'), subtitle: Text('A inteligência artificial já está integrada e estamos trabalhando para melhorar sua acuracidade. Em caso de dúvidas, contate um especialista.')))),
    ])),
  );
}
