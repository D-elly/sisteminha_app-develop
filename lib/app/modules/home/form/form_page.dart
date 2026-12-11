import 'package:flutter/material.dart';

import '../../../core/ui/widgets/sisteminha_app_appbar_back.dart';
import '../../../core/ui/widgets/sisteminha_app_title_page.dart';
import 'widgets/form_card.dart';

class FormPage extends StatelessWidget {
  const FormPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: SisteminhaAppAppbarBack(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SisteminhaAppTitlePage(
                title: 'Formulário',
                description:
                    'Respondendo esses fórmulários podemos melhor lhe ajudar com quaisquer dúvida',
              ),
              const SizedBox(
                height: 20,
              ),
              FormCard(
                title: '1 - Caracterização Socioeconômica',
              ),
              const SizedBox(
                height: 12,
              ),
              FormCard(
                title: '2 - Feedback sobre a Aplicação',
                formUrl: 'https://forms.gle/dZLMrYBzA8wjkuiy5',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
