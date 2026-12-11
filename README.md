# sisteminha_app

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Fórum de dúvidas

Abra **Perguntas frequentes → Fórum de dúvidas**. O produtor publica uma pergunta. Os dois perfis podem abrir uma pergunta para acompanhar suas respostas. Cada multiplicador pode acrescentar uma resposta ao tópico.

### Preparar o Firebase

1. No projeto Firebase de desenvolvimento, confira se o login por e-mail e senha e o Cloud Firestore estão habilitados. O cadastro pelo app cria o documento `producers/{uid}`.
2. O ZIP de origem não continha as regras publicadas. Compare as regras atuais do console com `firestore.rules` antes de ativar o fórum. O arquivo inclui os acessos usados pelo app a produtores e ao fórum. Integre permissões específicas de outros clientes que também utilizem esse banco. Qualquer regra ampla que permita gravar no fórum ou alterar livremente `isMultiplier` e `invitation` deve ser restringida.
3. No Firebase Console, em **Firestore Database → Regras**, publique o conjunto revisado no projeto de desenvolvimento.
4. No terminal, na pasta que contém `pubspec.yaml`, execute `flutter pub get` e `flutter run` com um dispositivo Android configurado.

### Conferir com dois perfis

- Cadastre duas contas de teste e mantenha a primeira como produtor. Na segunda, use um multiplicador existente ou conceda `invitation: true` ao perfil pelo console e aceite o convite no aplicativo.
- Na primeira conta, publique uma pergunta e abra o tópico. Ela deve conseguir ler as respostas e ver apenas a ação de criar perguntas.
- Na segunda, abra a pergunta, toque em **Responder** e publique. Confira a resposta no primeiro aparelho com o tópico aberto e novamente após reabrir o app.
- No simulador de regras, confira que o produtor recebe recusa ao criar um documento em `forumQuestions/{perguntaExistente}/answers/{id}` e ao alterar seu próprio `isMultiplier` para verdadeiro sem convite. As respostas são documentos independentes para preservar envios de multiplicadores diferentes.
