import 'package:flutter/material.dart';

import '../../core/ui/styles/colors_app.dart';
import '../../core/ui/styles/text_styles.dart';
import '../../core/ui/widgets/sisteminha_app_search_text_field.dart';
import 'widgets/faq_list.dart';
import 'forum_page.dart';

class FaqPage extends StatefulWidget {
  const FaqPage({super.key});

  @override
  State<FaqPage> createState() => _FaqPageState();
}

class _FaqPageState extends State<FaqPage> {
  String _searchQuery = '';

  void _onSearchChanged(String value) {
    setState(() {
      _searchQuery = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text(
                  'Como podemos ajudar você?',
                  style: TextStyles.i.textBold.copyWith(
                    fontSize: 20,
                    color: ColorsApp.i.primary,
                  ),
                ),
              ),
              const SizedBox(
                height: 12,
              ),
              const SizedBox(height: 12),
              SisteminhaAppSearchTextField(
                onChanged: _onSearchChanged,
                hintText: 'Pesquisar assunto',
              ),
              const SizedBox(
                height: 28,
              ),
              Text(
                'Perguntas frequentes',
                style: TextStyles.i.textBold.copyWith(
                  fontSize: 16,
                  color: ColorsApp.i.gray700,
                ),
              ),
              const SizedBox(
                height: 16,
              ),
              FaqList(searchQuery: _searchQuery),
              const SizedBox(
                height: 20,
              ),
              ListTile(
                leading: const Icon(Icons.forum_outlined),
                title: const Text('Fórum de dúvidas'),
                //subtitle: const Text('Perguntas dos produtores e respostas dos multiplicadores'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const ForumPage()),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
