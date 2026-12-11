import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

typedef _Posts = CollectionReference<Map<String, dynamic>>;

class ForumPage extends StatefulWidget {
  const ForumPage({super.key});

  @override
  State<ForumPage> createState() => _ForumPageState();
}

class _ForumPageState extends State<ForumPage> {
  final _uid = FirebaseAuth.instance.currentUser?.uid;
  final _questions = FirebaseFirestore.instance.collection('forumQuestions');
  late final _profile = FirebaseFirestore.instance
      .collection('producers')
      .doc(_uid)
      .snapshots();
  late final _feed = _questions.orderBy('createdAt', descending: true).snapshots();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Fórum de dúvidas')),
      body: _uid == null
          ? const Center(child: Text('Entre na sua conta para acessar o fórum.'))
          : StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
              stream: _profile,
              builder: (context, profile) {
                if (profile.hasError) return const Center(child: Text('Erro ao carregar o perfil.'));
                if (!profile.hasData) return const Center(child: CircularProgressIndicator());
                final data = profile.data!.data();
                if (data == null) return const Center(child: Text('Perfil de produtor não encontrado.'));
                final multiplier = data['isMultiplier'] == true;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (!multiplier)
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: FilledButton.icon(
                          icon: const Icon(Icons.add),
                          label: const Text('Fazer uma pergunta'),
                          onPressed: () => _compose(context, _questions, _uid!, false),
                        ),
                      ),
                    Expanded(
                      child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                        stream: _feed,
                        builder: (context, snapshot) {
                          if (snapshot.hasError) return const Center(child: Text('Erro ao carregar as perguntas.'));
                          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
                          final docs = snapshot.data!.docs;
                          if (docs.isEmpty) return const Center(child: Text('Nenhuma pergunta publicada.'));
                          return ListView.builder(
                            itemCount: docs.length,
                            itemBuilder: (context, index) {
                              final doc = docs[index];
                              return Card(
                                key: ValueKey(doc.id),
                                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                                child: ExpansionTile(
                                  title: Text(doc['text'] as String),
                                  subtitle: Text(doc['authorId'] == _uid ? 'Sua pergunta' : 'Produtor'),
                                  children: [
                                    _Replies(question: doc.reference, uid: _uid!, multiplier: multiplier),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ],
                );
              },
            ),
    );
  }
}

class _Replies extends StatefulWidget {
  final DocumentReference<Map<String, dynamic>> question;
  final String uid;
  final bool multiplier;

  const _Replies({required this.question, required this.uid, required this.multiplier});

  @override
  State<_Replies> createState() => _RepliesState();
}

class _RepliesState extends State<_Replies> {
  late final _answers = widget.question.collection('answers');
  late final _stream = _answers.orderBy('createdAt').snapshots();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
          stream: _stream,
          builder: (context, snapshot) {
            if (snapshot.hasError) return const ListTile(title: Text('Erro ao carregar as respostas.'));
            if (!snapshot.hasData) return const LinearProgressIndicator();
            final replies = snapshot.data!.docs;
            if (replies.isEmpty) return const ListTile(title: Text('Aguardando resposta de um multiplicador.'));
            return Column(
              children: [
                for (final reply in replies)
                  ListTile(
                    leading: const Icon(Icons.reply),
                    title: Text(reply['text'] as String),
                    subtitle: Text(reply['authorId'] == widget.uid ? 'Sua resposta' : 'Multiplicador'),
                  ),
              ],
            );
          },
        ),
        if (widget.multiplier)
          TextButton.icon(
            onPressed: () => _compose(context, _answers, widget.uid, true),
            icon: const Icon(Icons.reply),
            label: const Text('Responder'),
          ),
      ],
    );
  }
}

Future<void> _compose(BuildContext context, _Posts posts, String uid, bool answer) {
  return showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (_) => _Composer(posts: posts, uid: uid, answer: answer),
  );
}

class _Composer extends StatefulWidget {
  final _Posts posts;
  final String uid;
  final bool answer;

  const _Composer({required this.posts, required this.uid, required this.answer});

  @override
  State<_Composer> createState() => _ComposerState();
}

class _ComposerState extends State<_Composer> {
  final _controller = TextEditingController();
  bool _sending = false;
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final text = _controller.text.trim();
    if (_sending) return;
    if (text.isEmpty) {
      setState(() => _error = 'Escreva sua mensagem.');
      return;
    }
    setState(() {
      _sending = true;
      _error = null;
    });
    try {
      await widget.posts.add({
        'authorId': widget.uid,
        'text': text,
        'createdAt': FieldValue.serverTimestamp(),
      });
      if (mounted) Navigator.of(context).pop();
    } on FirebaseException catch (e) {
      if (!mounted) return;
      setState(() {
        _sending = false;
        _error = e.code == 'permission-denied'
            ? 'Seu perfil não tem permissão para publicar aqui.'
            : 'Falha ao publicar. Verifique sua conexão e tente novamente.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      scrollable: true,
      title: Text(widget.answer ? 'Responder à pergunta' : 'Nova pergunta'),
      content: TextField(
        controller: _controller,
        autofocus: true,
        enabled: !_sending,
        minLines: 2,
        maxLines: 6,
        maxLength: 2000,
        decoration: InputDecoration(
          labelText: widget.answer ? 'Sua resposta' : 'Sua pergunta',
          errorText: _error,
          errorMaxLines: 3,
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(_sending ? 'Fechar' : 'Cancelar')),
        FilledButton(onPressed: _sending ? null : _send, child: Text(_sending ? 'Publicando…' : 'Publicar')),
      ],
    );
  }
}
