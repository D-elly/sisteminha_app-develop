import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../core/ui/styles/colors_app.dart';
import '../../core/ui/styles/text_styles.dart';
import '../../core/ui/widgets/sisteminha_app_appbar_back.dart';
import '../../core/ui/widgets/sisteminha_app_title_page.dart';

/// Pedidos para virar multiplicador.
///
/// O produtor grava `multiplierRequest: 'pending'` no próprio cadastro. Um
/// administrador (usuário com documento em `admins/{uid}`, criado pelo
/// Firebase Console) aprova, o que concede o convite (`invitation: true`),
/// ou recusa (`multiplierRequest: 'rejected'`). Depois de aprovado, o produtor
/// aceita o convite pela tela de convite que já existe.
class MultiplierRequests {
  MultiplierRequests._();

  static final _db = FirebaseFirestore.instance;
  static CollectionReference<Map<String, dynamic>> get _producers => _db.collection('producers');

  static Future<void> request(String uid) => _producers.doc(uid).update({
        'multiplierRequest': 'pending',
        'multiplierRequestedAt': FieldValue.serverTimestamp(),
      });

  /// Emite `true` se o usuário for administrador. Sem permissão para ler
  /// `admins` (regras antigas), emite `false`.
  static Stream<bool> isAdmin(String uid) {
    return _db
        .collection('admins')
        .doc(uid)
        .snapshots()
        .map((doc) => doc.exists)
        .transform(StreamTransformer.fromHandlers(handleError: (_, __, sink) => sink.add(false)));
  }

  static Stream<QuerySnapshot<Map<String, dynamic>>> pending() =>
      _producers.where('multiplierRequest', isEqualTo: 'pending').snapshots();

  static Future<void> approve(String uid) => _producers.doc(uid).update({
        'invitation': true,
        'multiplierRequest': FieldValue.delete(),
        'multiplierRequestedAt': FieldValue.delete(),
      });

  static Future<void> reject(String uid) => _producers.doc(uid).update({
        'multiplierRequest': 'rejected',
      });
}

class MultiplierRequestsPage extends StatefulWidget {
  const MultiplierRequestsPage({super.key});

  @override
  State<MultiplierRequestsPage> createState() => _MultiplierRequestsPageState();
}

class _MultiplierRequestsPageState extends State<MultiplierRequestsPage> {
  final _stream = MultiplierRequests.pending();
  final _busy = <String>{};

  Future<void> _review(String uid, String name, bool approve) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(approve ? 'Aprovar pedido' : 'Recusar pedido'),
        content: Text(approve
            ? '$name receberá um convite para se tornar multiplicador.'
            : 'O pedido de $name será recusado. Ele poderá pedir novamente depois.'),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: const Text('Cancelar')),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(approve ? 'Aprovar' : 'Recusar'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    setState(() => _busy.add(uid));
    try {
      await (approve ? MultiplierRequests.approve(uid) : MultiplierRequests.reject(uid));
    } on FirebaseException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(e.code == 'permission-denied'
            ? 'Você não tem permissão para revisar pedidos.'
            : 'Falha ao salvar. Verifique sua conexão e tente novamente.'),
      ));
    } finally {
      if (mounted) setState(() => _busy.remove(uid));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: SisteminhaAppAppbarBack(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SisteminhaAppTitlePage(
              title: 'Pedidos de multiplicador',
              description: 'Produtores que pediram para se tornar multiplicadores.',
            ),
            const SizedBox(height: 12),
            Expanded(
              child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                stream: _stream,
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return const Center(child: Text('Erro ao carregar os pedidos.'));
                  }
                  if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
                  final docs = [...snapshot.data!.docs]..sort((a, b) {
                      final ta = a.data()['multiplierRequestedAt'];
                      final tb = b.data()['multiplierRequestedAt'];
                      if (ta is! Timestamp || tb is! Timestamp) return 0;
                      return ta.compareTo(tb);
                    });
                  if (docs.isEmpty) return const Center(child: Text('Nenhum pedido pendente.'));
                  return ListView.separated(
                    itemCount: docs.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final doc = docs[index];
                      return _RequestCard(
                        key: ValueKey(doc.id),
                        data: doc.data(),
                        busy: _busy.contains(doc.id),
                        onReview: (approve) => _review(doc.id, _name(doc.data()), approve),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

String _name(Map<String, dynamic> data) {
  final name = (data['name'] as String?)?.trim() ?? '';
  return name.isEmpty ? 'Produtor sem nome' : name;
}

class _RequestCard extends StatelessWidget {
  final Map<String, dynamic> data;
  final bool busy;
  final ValueChanged<bool> onReview;

  const _RequestCard({super.key, required this.data, required this.busy, required this.onReview});

  @override
  Widget build(BuildContext context) {
    final requestedAt = data['multiplierRequestedAt'];
    final details = [
      if ((data['email'] as String?)?.isNotEmpty ?? false) data['email'] as String,
      if ((data['contact'] as String?)?.isNotEmpty ?? false) data['contact'] as String,
      if (requestedAt is Timestamp) 'Pedido em ${DateFormat('dd/MM/yyyy HH:mm').format(requestedAt.toDate())}',
    ];
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: ColorsApp.i.gray200),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _name(data),
            style: TextStyles.i.textSemiBold.copyWith(fontSize: 16, color: ColorsApp.i.gray900),
          ),
          for (final line in details)
            Text(line, style: TextStyles.i.textRegular.copyWith(fontSize: 13, color: ColorsApp.i.gray500)),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: busy
                ? const [SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2))]
                : [
                    TextButton(
                      onPressed: () => onReview(false),
                      style: TextButton.styleFrom(foregroundColor: ColorsApp.i.red500),
                      child: const Text('Recusar'),
                    ),
                    const SizedBox(width: 8),
                    FilledButton(
                      onPressed: () => onReview(true),
                      style: FilledButton.styleFrom(backgroundColor: ColorsApp.i.primary),
                      child: const Text('Aprovar'),
                    ),
                  ],
          ),
        ],
      ),
    );
  }
}

/// Card "Torne-se Multiplicador" da Home, conforme a situação do produtor.
class BecomeMultiplierTile extends StatelessWidget {
  final bool isMultiplier;
  final bool invitation;
  final String? request;
  final Widget Function(String subtitle, bool notification) card;

  const BecomeMultiplierTile({
    super.key,
    required this.isMultiplier,
    required this.invitation,
    required this.request,
    required this.card,
  });

  Future<void> _ask(BuildContext context) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Tornar-se multiplicador'),
        content: const Text(
          'Seu pedido será enviado para a administração. '
          'Se for aprovado, você receberá um convite aqui na tela inicial.',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: const Text('Cancelar')),
          FilledButton(onPressed: () => Navigator.of(context).pop(true), child: const Text('Enviar pedido')),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    try {
      await MultiplierRequests.request(uid);
      messenger.showSnackBar(const SnackBar(content: Text('Pedido enviado! Aguarde a aprovação.')));
    } on FirebaseException catch (e) {
      messenger.showSnackBar(SnackBar(
        content: Text(e.code == 'permission-denied'
            ? 'Não foi possível enviar o pedido: permissão negada.'
            : 'Falha ao enviar o pedido. Verifique sua conexão e tente novamente.'),
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isMultiplier) return const SizedBox.shrink();
    if (invitation) {
      return InkWell(
        onTap: () => Navigator.of(context).pushNamed('/home/invitation'),
        child: card('Você foi convidado, abra!', true),
      );
    }
    if (request == 'pending') {
      return InkWell(
        onTap: () => ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Seu pedido está aguardando aprovação.')),
        ),
        child: card('Pedido enviado, aguardando aprovação', false),
      );
    }
    return InkWell(
      onTap: () => _ask(context),
      child: card(
        request == 'rejected' ? 'Pedido recusado. Toque para pedir de novo' : 'Toque para enviar seu pedido',
        false,
      ),
    );
  }
}
