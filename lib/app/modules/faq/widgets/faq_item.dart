import 'package:flutter/material.dart';

import '../../../core/ui/styles/colors_app.dart';
import '../../../core/ui/styles/text_styles.dart';

class FaqItem extends StatefulWidget {
  final String question;
  final String answer;
  final bool isInitiallyExpanded;

  const FaqItem({
    super.key,
    required this.question,
    required this.answer,
    this.isInitiallyExpanded = false,
  });

  @override
  State<FaqItem> createState() => _FaqItemState();
}

class _FaqItemState extends State<FaqItem> {
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();

    _isExpanded = widget.isInitiallyExpanded;
  }

  TextStyle get _titleStyle => _isExpanded
      ? TextStyles.i.textSemiBold.copyWith(
          fontSize: 14,
          color: Colors.black,
        )
      : TextStyles.i.textRegular.copyWith(
          fontSize: 14,
          color: ColorsApp.i.gray700,
        );

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(
          color: ColorsApp.i.green200,
        ),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
        ),
        child: ExpansionTile(
          initiallyExpanded: widget.isInitiallyExpanded,
          title: Text(
            widget.question,
            style: _titleStyle,
          ),
          onExpansionChanged: (isExpanded) {
            setState(() {
              _isExpanded = isExpanded;
            });
          },
          trailing: Icon(
            _isExpanded ? Icons.remove : Icons.add,
            color: _isExpanded ? ColorsApp.i.red500 : ColorsApp.i.primary,
          ),
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
              child: Text(
                widget.answer,
                style: TextStyles.i.textRegular.copyWith(
                  fontSize: 14,
                  color: ColorsApp.i.gray800,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
