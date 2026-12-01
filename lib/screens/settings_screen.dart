import 'package:material_ui/material_ui.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ajustes'),
      ),
      body: ListView(
        children: const [
          ListTile(
            leading: Icon(Icons.palette_outlined),
            title: Text('Aparência'),
            subtitle: Text('Tema do aplicativo'),
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.storage_outlined),
            title: Text('Armazenamento'),
            subtitle: Text('Gerenciar análises'),
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.psychology_outlined),
            title: Text('Inteligência artificial'),
            subtitle: Text('Integração pendente'),
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('Sobre o AgroVision'),
            subtitle: Text('Versão 1.0'),
          ),
        ],
      ),
    );
  }
}