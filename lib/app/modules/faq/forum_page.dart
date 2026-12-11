import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

typedef _Posts = CollectionReference<Map<String, dynamic>>;
typedef _Question = DocumentSnapshot<Map<String, dynamic>>;

const _maxLength = 2000;
final _timeFormat = DateFormat('dd/MM HH:mm');

String _formatTime(Object? value) =>
    value is Timestamp ? _timeFormat.format(value.toDate()) : 'enviando…';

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
                          onPressed: () => _compose(context, _questions, _uid),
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
                              final mine = doc['authorId'] == _uid;
                              return Card(
                                key: ValueKey(doc.id),
                                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                                child: ListTile(
                                  leading: const Icon(Icons.forum_outlined),
                                  title: Text(
                                    doc['text'] as String,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  subtitle: Text(
                                    '${mine ? 'Sua pergunta' : 'Produtor'} · ${_formatTime(doc.data()['createdAt'])}',
                                  ),
                                  trailing: const Icon(Icons.chevron_right),
                                  onTap: () => Navigator.of(context).push(
                                    MaterialPageRoute<void>(
                                      builder: (_) => _ChatPage(question: doc, uid: _uid, multiplier: multiplier),
                                    ),
                                  ),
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

/// Conversa de uma pergunta: o produtor que a criou e os multiplicadores
/// trocam mensagens; os demais membros do fórum só acompanham.
class _ChatPage extends StatefulWidget {
  final _Question question;
  final String uid;
  final bool multiplier;

  const _ChatPage({required this.question, required this.uid, required this.multiplier});

  @override
  State<_ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<_ChatPage> {
  // As mensagens continuam na subcoleção `answers` para manter as respostas já publicadas.
  late final _messages = widget.question.reference.collection('answers');
  late final _stream = _messages.orderBy('createdAt', descending: true).snapshots();
  late final String _ownerId = widget.question['authorId'] as String;
  late final bool _canSend = widget.multiplier || _ownerId == widget.uid;
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _send() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    _controller.clear();
    // Não espera o servidor: offline, a mensagem aparece como "enviando…" e sobe depois.
    _messages.add({
      'authorId': widget.uid,
      'text': text,
      'createdAt': FieldValue.serverTimestamp(),
    }).then<void>((_) {}, onError: (Object e) {
      if (!mounted) return;
      if (_controller.text.isEmpty) _controller.text = text;
      final denied = e is FirebaseException && e.code == 'permission-denied';
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(denied
            ? 'Seu perfil não tem permissão para enviar mensagens nesta conversa.'
            : 'Falha ao enviar. Verifique sua conexão e tente novamente.'),
      ));
    });
  }

  String _label(String authorId) {
    if (authorId == widget.uid) return 'Você';
    return authorId == _ownerId ? 'Produtor' : 'Multiplicador';
  }

  @override
  Widget build(BuildContext context) {
    final question = widget.question;
    return Scaffold(
      appBar: AppBar(
        title: Text(question['text'] as String, maxLines: 1, overflow: TextOverflow.ellipsis),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                stream: _stream,
                builder: (context, snapshot) {
                  if (snapshot.hasError) return const Center(child: Text('Erro ao carregar as mensagens.'));
                  if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
                  final messages = snapshot.data!.docs;
                  // Lista invertida: a mensagem mais nova fica embaixo e a pergunta, no topo.
                  return ListView.builder(
                    reverse: true,
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    itemCount: messages.length + 2,
                    itemBuilder: (context, index) {
                      if (index == messages.length + 1) {
                        return _Bubble(
                          text: question['text'] as String,
                          label: _label(_ownerId),
                          time: _formatTime(question.data()?['createdAt']),
                          mine: _ownerId == widget.uid,
                        );
                      }
                      if (index == messages.length) {
                        return messages.isEmpty
                            ? const Padding(
                                padding: EdgeInsets.all(16),
                                child: Text('Aguardando resposta de um multiplicador.', textAlign: TextAlign.center),
                              )
                            : const SizedBox.shrink();
                      }
                      final message = messages[index];
                      final authorId = message['authorId'] as String;
                      return _Bubble(
                        key: ValueKey(message.id),
                        text: message['text'] as String,
                        label: _label(authorId),
                        time: _formatTime(message.data()['createdAt']),
                        mine: authorId == widget.uid,
                      );
                    },
                  );
                },
              ),
            ),
            if (_canSend)
              _InputBar(controller: _controller, onSend: _send)
            else
              const Padding(
                padding: EdgeInsets.all(12),
                child: Text(
                  'Somente o autor da pergunta e os multiplicadores podem enviar mensagens.',
                  textAlign: TextAlign.center,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Bubble extends StatelessWidget {
  final String text;
  final String label;
  final String time;
  final bool mine;

  const _Bubble({super.key, required this.text, required this.label, required this.time, required this.mine});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final foreground = mine ? colors.onPrimaryContainer : colors.onSurface;
    return Align(
      alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.78),
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 4),
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 6),
          decoration: BoxDecoration(
            color: mine ? colors.primaryContainer : colors.surfaceContainerHighest,
            borderRadius: BorderRadius.only(
              topLeft: const Radius.circular(16),
              topRight: const Radius.circular(16),
              bottomLeft: Radius.circular(mine ? 16 : 4),
              bottomRight: Radius.circular(mine ? 4 : 16),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (!mine)
                Text(label, style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12, color: colors.primary)),
              Text(text, style: TextStyle(color: foreground)),
              const SizedBox(height: 2),
              Align(
                alignment: Alignment.bottomRight,
                child: Text(time, style: TextStyle(fontSize: 11, color: foreground.withValues(alpha: 0.6))),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InputBar extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSend;

  const _InputBar({required this.controller, required this.onSend});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 4, 8, 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              minLines: 1,
              maxLines: 5,
              textCapitalization: TextCapitalization.sentences,
              inputFormatters: [LengthLimitingTextInputFormatter(_maxLength)],
              decoration: InputDecoration(
                hintText: 'Escreva uma mensagem',
                filled: true,
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none),
              ),
            ),
          ),
          const SizedBox(width: 4),
          ValueListenableBuilder<TextEditingValue>(
            valueListenable: controller,
            builder: (context, value, _) => IconButton.filled(
              tooltip: 'Enviar',
              icon: const Icon(Icons.send),
              onPressed: value.text.trim().isEmpty ? null : onSend,
            ),
          ),
        ],
      ),
    );
  }
}

Future<void> _compose(BuildContext context, _Posts posts, String uid) {
  return showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (_) => _Composer(posts: posts, uid: uid),
  );
}

class _Composer extends StatefulWidget {
  final _Posts posts;
  final String uid;

  const _Composer({required this.posts, required this.uid});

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
      setState(() => _error = 'Escreva sua pergunta.');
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
      title: const Text('Nova pergunta'),
      content: TextField(
        controller: _controller,
        autofocus: true,
        enabled: !_sending,
        minLines: 2,
        maxLines: 6,
        maxLength: _maxLength,
        decoration: InputDecoration(
          labelText: 'Sua pergunta',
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
