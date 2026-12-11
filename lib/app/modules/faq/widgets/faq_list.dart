import 'package:flutter/material.dart';

import '../../../core/ui/helpers/size_extensions.dart';
import '../../../core/ui/styles/colors_app.dart';
import '../../../core/ui/styles/text_styles.dart';
import '../../../data/faq_data.dart';
import 'faq_item.dart';

class FaqList extends StatelessWidget {
  final String searchQuery;

  const FaqList({
    super.key,
    this.searchQuery = '',
  });

  @override
  Widget build(BuildContext context) {
    final filteredFaq = mockFaq.where((faq) {
      final question = faq['question']!.toLowerCase();
      final answer = faq['answer']!.toLowerCase();
      final query = searchQuery.toLowerCase();

      return question.contains(query) || answer.contains(query);
    }).toList();

    if (filteredFaq.isEmpty) {
      return SizedBox(
        height: context.percentHeight(.38),
        child: Center(
          child: Text(
            'Nenhum resultado encontrado',
            style: TextStyles.i.textBold.copyWith(
              fontSize: 20,
              color: ColorsApp.i.primary,
            ),
          ),
        ),
      );
    }

    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: filteredFaq.length,
      itemBuilder: (context, index) {
        return FaqItem(
          question: filteredFaq[index]['question']!,
          answer: filteredFaq[index]['answer']!,
          isInitiallyExpanded: index == 0,
        );
      },
    );
  }
}
