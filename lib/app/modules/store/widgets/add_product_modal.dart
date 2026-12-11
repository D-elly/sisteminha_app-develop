import 'package:flutter/material.dart';

import '../../../core/ui/styles/colors_app.dart';
import '../../../core/ui/styles/text_styles.dart';
import '../../../core/ui/widgets/sisteminha_app_button.dart';

class AddProductModal extends StatefulWidget {
  final String productName;
  final String imagePath;
  final double basePrice;

  const AddProductModal({
    super.key,
    required this.productName,
    required this.imagePath,
    required this.basePrice,
  });

  @override
  State<AddProductModal> createState() => _AddProductModalState();
}

class _AddProductModalState extends State<AddProductModal> {
  int _quantity = 1;

  void _incrementQuantity() {
    setState(() {
      _quantity++;
    });
  }

  void _decrementQuantity() {
    if (_quantity > 1) {
      setState(() {
        _quantity--;
      });
    }
  }

  bool get _isNetwork =>
      widget.imagePath.startsWith('http://') ||
      widget.imagePath.startsWith('https://');

  @override
  Widget build(BuildContext context) {
    final double totalPrice = widget.basePrice * _quantity;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: _isNetwork
                    ? Image.network(
                        widget.imagePath,
                        height: 112,
                        width: 112,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Center(
                          child: Icon(
                            Icons.broken_image,
                            size: 48,
                            color: ColorsApp.i.gray300,
                          ),
                        ),
                      )
                    : Image.asset(
                        widget.imagePath,
                        height: 112,
                        width: 112,
                        fit: BoxFit.cover,
                      ),
              ),
              const SizedBox(
                width: 16,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(
                      height: 18,
                    ),
                    Text(
                      widget.productName,
                      style: TextStyles.i.textRegular.copyWith(
                        fontSize: 14,
                        color: ColorsApp.i.green800,
                      ),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Text(
                      'R\$ ${widget.basePrice.toStringAsFixed(2).replaceAll('.', ',')}',
                      style: TextStyles.i.textBold.copyWith(
                        fontSize: 16,
                        color: ColorsApp.i.green900,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                width: 8,
              ),
              Material(
                shape: const CircleBorder(),
                color: ColorsApp.i.gray400,
                child: InkWell(
                  onTap: () => Navigator.of(context).pop(),
                  customBorder: const CircleBorder(),
                  child: SizedBox(
                    width: 24,
                    height: 24,
                    child: Icon(
                      Icons.close,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 34,
          ),
          Text(
            'Selecione a quantidade para adicionar ao carrinho',
            textAlign: TextAlign.center,
            style: TextStyles.i.textRegular.copyWith(
              fontSize: 14,
              color: ColorsApp.i.gray500,
            ),
          ),
          const SizedBox(
            height: 34,
          ),
          Container(
            decoration: BoxDecoration(
              border: Border.all(
                color: ColorsApp.i.green200,
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            height: 52,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(
                    Icons.remove,
                    color: Colors.black,
                    size: 24,
                  ),
                  onPressed: _decrementQuantity,
                ),
                Text(
                  '$_quantity',
                  style: TextStyles.i.textBold.copyWith(
                    fontSize: 18,
                    color: Colors.black,
                  ),
                ),
                IconButton(
                  icon: const Icon(
                    Icons.add,
                    color: Colors.black,
                    size: 24,
                  ),
                  onPressed: _incrementQuantity,
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 34,
          ),
          SisteminhaAppButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            backgroundColor: ColorsApp.i.secondary,
            borderSide: BorderSide(color: ColorsApp.i.blue400),
            label:
                'ADICIONAR (R\$ ${totalPrice.toStringAsFixed(2).replaceAll('.', ',')})',
          ),
          const SizedBox(
            height: 34,
          ),
        ],
      ),
    );
  }
}
