import 'package:material_ui/material_ui.dart';

import '../services/app_theme.dart';
import 'history_screen.dart';

class SettingsScreen extends StatelessWidget {
  final AppThemeController themeController;

  const SettingsScreen({super.key, required this.themeController});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ajustes'),
      ),
      body: ListView(
        children: [
          AnimatedBuilder(
            animation: themeController,
            builder: (context, _) => SwitchListTile(
              secondary: const Icon(Icons.palette_outlined),
              title: const Text('Modo escuro'),
              subtitle: const Text('Aplicar tema escuro ao aplicativo'),
              value: themeController.isDarkMode,
              onChanged: (enabled) async {
                try {
                  await themeController.setDarkMode(enabled);
                } catch (error) {
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Não foi possível salvar a preferência de tema: $error',
                      ),
                    ),
                  );
                }
              },
            ),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.history),
            title: const Text('Histórico'),
            subtitle: const Text('Ver análises salvas'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const HistoryScreen()),
            ),
          ),
          const Divider(),
          const ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('Sobre o AgroVision'),
            subtitle: Text('Versão 1.0'),
          ),
        ],
      ),
    );
  }
}