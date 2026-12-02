import 'dart:io';

import 'package:material_ui/material_ui.dart';

import '../models/analysis.dart';
import '../services/recommendation_service.dart';

class ResultScreen extends StatelessWidget {
  final Analysis analysis;
  final String? imagePath;

  static const double confidenceThreshold = 0.70;

  const ResultScreen({
    super.key,
    required this.analysis,
    this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    final confidence = analysis.confidence;

    final bool isInconclusive =
        analysis.demo || confidence == null || confidence < confidenceThreshold;
    final bool isImagePotentiallyIncompatible = !analysis.demo &&
        confidence != null &&
        confidence < confidenceThreshold;

    if (isImagePotentiallyIncompatible) {
      return _buildIncompatibleImageScreen(context);
    }

    final recommendation = RecommendationService.getByLabel(analysis.label);

    final Color statusColor = isInconclusive
        ? const Color(0xFFB7791F)
        : recommendation.isPest
            ? const Color(0xFFB45309)
            : const Color(0xFF2E7D32);

    final String statusText = analysis.demo
        ? 'Resultado demonstrativo'
        : isInconclusive
            ? 'Diagnóstico mais provável'
            : recommendation.isPest
                ? 'Possível presença de praga'
                : 'Sem indícios das pragas analisadas';

    final IconData statusIcon = analysis.demo
        ? Icons.info_outline
        : isInconclusive
            ? Icons.search
            : recommendation.isPest
                ? Icons.warning_amber_rounded
                : Icons.check_circle_outline;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Resultado da análise'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // Fotografia analisada
            if (imagePath != null) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.file(
                  File(imagePath!),
                  height: 240,
                  width: double.infinity,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return const SizedBox(
                      height: 120,
                      child: Center(
                        child: Text('Imagem indisponível'),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Imagem analisada',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
            ],

            // Aviso para registros demonstrativos antigos
            if (analysis.demo) ...[
              const Card(
                child: ListTile(
                  leading: Icon(Icons.info_outline),
                  title: Text('Resultado demonstrativo'),
                  subtitle: Text(
                    'Este registro não foi gerado pela IA.',
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],

            // Card principal do diagnóstico
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: statusColor.withValues(alpha: 0.09),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: statusColor.withValues(alpha: 0.3),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Status do diagnóstico
                  Row(
                    children: [
                      Icon(
                        statusIcon,
                        color: statusColor,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          statusText,
                          style: TextStyle(
                            color: statusColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Classe prevista sempre em destaque
                  Text(
                    analysis.label,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),

                  const SizedBox(height: 4),

                  // Nome científico da classe prevista
                  if (!analysis.demo)
                    Text(
                      recommendation.scientificName,
                      style: const TextStyle(
                        fontStyle: FontStyle.italic,
                      ),
                    ),

                  const SizedBox(height: 24),

                  // Confiança da inteligência artificial
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Expanded(
                        child: Text('Confiança do modelo'),
                      ),
                      Text(
                        confidence == null
                            ? 'Indisponível'
                            : '${(confidence * 100).toStringAsFixed(1)}%',
                        style: TextStyle(
                          color: statusColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),

                  // Barra de confiança
                  if (confidence != null) ...[
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: confidence.clamp(0.0, 1.0).toDouble(),
                        minHeight: 10,
                        color: statusColor,
                        backgroundColor: statusColor.withValues(alpha: 0.15),
                      ),
                    ),
                  ],

                  // Aviso secundário de baixa confiança
                  if (isInconclusive && !analysis.demo) ...[
                    const SizedBox(height: 16),
                    Divider(
                      color: statusColor.withValues(alpha: 0.25),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.warning_amber_rounded,
                          color: statusColor,
                          size: 24,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                confidence == null
                                    ? 'Confiança indisponível'
                                    : 'Resultado pouco conclusivo',
                                style: TextStyle(
                                  color: statusColor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                confidence == null
                                    ? 'Não foi possível determinar '
                                        'a confiança desta análise.'
                                        : 'Esta foi a categoria mais '
                                            'provável identificada pela IA. '
                                            'Entretanto, a confiança está '
                                            'abaixo do limite de '
                                            '${(confidenceThreshold * 100).toStringAsFixed(0)}%. '
                                            'Recomenda-se uma nova fotografia '
                                            'para confirmar o diagnóstico.',
                                style: const TextStyle(
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Informações sobre a identificação
            if (!analysis.demo) ...[
              _buildSection(
                context,
                icon: Icons.info_outline,
                title: isInconclusive
                    ? 'Sobre a possível identificação'
                    : 'Sobre a identificação',
                children: [
                  if (isInconclusive) ...[
                    const Text(
                      'As informações abaixo correspondem '
                      'à categoria mais provável, mas o '
                      'diagnóstico ainda precisa ser confirmado.',
                      style: TextStyle(
                        fontStyle: FontStyle.italic,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                  Text(recommendation.description),
                ],
              ),
              const SizedBox(height: 16),
            ],

            // Orientações para resultados pouco conclusivos
            if (isInconclusive && !analysis.demo)
              _buildSection(
                context,
                icon: Icons.camera_alt_outlined,
                title: 'Como melhorar o diagnóstico',
                children: [
                  const Text(
                    'Para confirmar a identificação e obter '
                    'orientações de manejo mais adequadas, '
                    'recomendamos uma nova fotografia.',
                  ),
                  const SizedBox(height: 16),
                  _buildAction(
                    'Aproxime a câmera da folha ou do inseto.',
                  ),
                  _buildAction(
                    'Utilize iluminação natural e uniforme.',
                  ),
                  _buildAction(
                    'Evite reflexos, sombras e imagens desfocadas.',
                  ),
                  _buildAction(
                    'Fotografe uma folha de soja por vez.',
                  ),
                  _buildAction(
                    'Mantenha o objeto analisado no centro da imagem.',
                  ),
                ],
              ),

            // Recomendações para diagnósticos com confiança suficiente
            if (!isInconclusive)
              _buildSection(
                context,
                icon: Icons.eco_outlined,
                title: 'Recomendações de manejo',
                children: [
                  ...recommendation.actions.map(_buildAction),
                  const SizedBox(height: 8),
                  const Text(
                    'Referência: princípios do MIP-Soja — Embrapa.',
                    style: TextStyle(
                      fontSize: 12,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),

            const SizedBox(height: 16),

            // Aviso sobre as limitações da inteligência artificial
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.info_outline),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'O AgroVision é uma ferramenta experimental '
                        'de apoio à identificação de pragas. '
                        'O resultado não substitui uma avaliação '
                        'agronômica especializada.',
                        style: TextStyle(fontSize: 13),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Botão para realizar outra análise
            FilledButton.icon(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: const Icon(
                Icons.document_scanner_outlined,
              ),
              label: const Padding(
                padding: EdgeInsets.symmetric(vertical: 14),
                child: Text('Nova análise'),
              ),
            ),

            const SizedBox(height: 8),

            // Botão para retornar à tela principal
            OutlinedButton.icon(
              onPressed: () {
                Navigator.popUntil(
                  context,
                  (route) => route.isFirst,
                );
              },
              icon: const Icon(Icons.home_outlined),
              label: const Padding(
                padding: EdgeInsets.symmetric(vertical: 14),
                child: Text('Voltar à tela principal'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIncompatibleImageScreen(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Resultado da análise'),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: colorScheme.tertiaryContainer,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.image_not_supported_outlined,
                    size: 48,
                    color: colorScheme.onTertiaryContainer,
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'Imagem incompatível',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Não foi possível analisar esta imagem com confiança '
                  'suficiente. Ela pode estar fora das categorias reconhecidas '
                  'pelo AgroVision ou não ter qualidade adequada.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 20),
                Card(
                  child: ListTile(
                    leading: Icon(
                      Icons.photo_camera_outlined,
                      color: colorScheme.primary,
                    ),
                    title: const Text('Tente outra foto'),
                    subtitle: const Text(
                      'Centralize a planta ou o inseto e use boa iluminação.',
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Voltar'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Componente reutilizável para seções de informações
  Widget _buildSection(
    BuildContext context, {
    required IconData icon,
    required String title,
    required List<Widget> children,
  }) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  icon,
                  color: const Color(0xFF2E7D32),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }

  // Componente reutilizável para recomendações individuais
  Widget _buildAction(String action) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.check_circle_outline,
            color: Color(0xFF2E7D32),
            size: 20,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(action),
          ),
        ],
      ),
    );
  }
}
