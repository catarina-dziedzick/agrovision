
class Recommendation {
  final String scientificName;
  final String description;
  final List<String> actions;
  final bool isPest;

  const Recommendation({
    required this.scientificName,
    required this.description,
    required this.actions,
    required this.isPest,
  });
}

class RecommendationService {
  static Recommendation getByLabel(String label) {
    switch (label) {
      case 'Lagarta':
        return const Recommendation(
          scientificName: 'Lepidoptera (fase larval)',
          description:
              'Possível presença de lagartas. Algumas espécies '
              'podem consumir folhas e comprometer o '
              'desenvolvimento da soja.',
          isPest: true,
          actions: [
            'Inspecione as folhas das plantas próximas.',
            'Monitore a presença de lagartas e a intensidade da desfolha.',
            'Observe a presença de inimigos naturais.',
            'Consulte um engenheiro agrônomo antes de realizar o controle.',
          ],
        );

      case 'Vaquinha-da-soja':
        return const Recommendation(
          scientificName: 'Diabrotica speciosa',
          description:
              'Possível presença de vaquinha-da-soja, '
              'um inseto que pode causar danos às folhas '
              'e outras estruturas vegetais.',
          isPest: true,
          actions: [
            'Inspecione as plantas próximas.',
            'Observe perfurações e danos nas folhas.',
            'Monitore a população de insetos na lavoura.',
            'Procure orientação agronômica para definir o manejo adequado.',
          ],
        );

      case 'Planta saudável':
        return const Recommendation(
          scientificName: 'Glycine max (soja)',
          description:
              'A imagem apresenta características compatíveis '
              'com a classe saudável do modelo.',
          isPest: false,
          actions: [
            'Mantenha o monitoramento periódico da lavoura.',
            'Observe possíveis alterações nas folhas.',
            'Continue acompanhando o desenvolvimento das plantas.',
            'Realize novas análises caso identifique alterações.',
          ],
        );

      default:
        return const Recommendation(
          scientificName: 'Não identificado',
          description:
              'Não foi possível associar o resultado '
              'a uma categoria conhecida.',
          isPest: false,
          actions: [
            'Capture uma nova fotografia.',
            'Garanta uma boa iluminação.',
            'Consulte um profissional especializado.',
          ],
        );
    }
  }
}