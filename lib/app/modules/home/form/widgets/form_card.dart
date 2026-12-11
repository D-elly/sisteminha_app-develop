import 'package:flutter/material.dart';

import '../../../../core/ui/styles/colors_app.dart';
import '../../../../core/ui/styles/text_styles.dart';
import '../google_form_page.dart';

class FormCard extends StatelessWidget {
  final String _title;
  final String? _formUrl;

  const FormCard({
    super.key,
    required String title,
    String? formUrl,
  })  : _title = title,
        _formUrl = formUrl;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _title,
          style: TextStyles.i.textSemiBold.copyWith(
            fontSize: 16,
            color: ColorsApp.i.gray700,
          ),
        ),
        Row(
          children: [
            Icon(
              Icons.open_in_new,
              color: ColorsApp.i.secondary,
            ),
            const SizedBox(
              width: 4,
            ),
            TextButton(
              onPressed: _formUrl != null
                  ? () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) =>
                              GoogleFormPage(formUrl: _formUrl),
                        ),
                      )
                  : null,
              child: Text(
                'Clique aqui',
                style: TextStyles.i.textSemiBold.copyWith(
                  fontSize: 16,
                  color: ColorsApp.i.secondary,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
