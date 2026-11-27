# AgroVision — MVP Flutter

Base Android do TG AgroVision. A IA está desativada: o serviço retorna uma categoria fixa, explicitamente marcada como demonstração, sem confiança inventada.

## Como executar no Windows
1. Extraia o ZIP e abra a pasta agrovision no VS Code.
2. Confirme que `flutter doctor -v` funciona e que o Android SDK está configurado.
3. No terminal dentro da pasta agrovision, execute `flutter create --platforms=android --project-name agrovision --org br.com.agrovision .` para gerar os arquivos nativos Android. O comando sem --overwrite deve preservar os arquivos existentes.
4. Execute `flutter pub get`.
5. Inicie um emulador Android no Device Manager do Android Studio ou conecte um celular com depuração USB.
6. Execute `flutter devices`, depois `flutter run`.
7. Para verificar o código: `flutter analyze`. O teste inicial do template Flutter, se gerado, pode precisar ser removido ou substituído, pois testa o contador padrão.

## Estrutura
- lib/main.dart: tema e entrada.
- lib/screens/: início, captura, resultado e histórico.
- lib/models/analysis.dart: registro de análise.
- lib/services/classifier.dart: contrato e implementação demonstrativa.
- lib/services/history.dart: persistência local com SharedPreferences.

O histórico guarda categoria, data, confiança opcional e indicador de demonstração; não guarda as fotografias. A câmera e galeria utilizam image_picker. Não há login, backend ou IA real. Para integrar a IA, implementar Classifier com TensorFlow Lite e substituir DemoClassifier na tela de captura.

## Validação pendente
O ambiente onde esta base foi criada não possui Flutter SDK, portanto a compilação e os testes em Android ainda precisam ser feitos no seu computador. Os arquivos nativos serão gerados pelo flutter create.
