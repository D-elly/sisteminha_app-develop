import 'package:flutter/material.dart';

import '../../../core/ui/styles/colors_app.dart';
import '../../../core/ui/styles/text_styles.dart';
import 'add_product_modal.dart';

class ProductCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final String price;

  const ProductCard({
    super.key,
    required this.imagePath,
    required this.title,
    required this.price,
  });

  bool get _isNetwork =>
      imagePath.startsWith('http://') || imagePath.startsWith('https://');

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Stack(
              children: [
                Positioned.fill(
                  child: Container(
                    color: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.all(0),
                      child: ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(12),
                        ),
                        child: _isNetwork
                            ? Image.network(
                                imagePath,
                                // fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => Center(
                                  child: Icon(
                                    Icons.broken_image,
                                    size: 48,
                                    color: ColorsApp.i.gray300,
                                  ),
                                ),
                              )
                            : Image.asset(
                                imagePath,
                                // fit: BoxFit.cover,
                              ),
                      ),
                    ),
                  ),
                ),
                // Positioned(
                //   left: 8,
                //   bottom: 8,
                //   child: Icon(
                //     Icons.copyright_rounded,
                //     size: 14,
                //     color: ColorsApp.i.green200,
                //   ),
                // ),
                Positioned(
                  right: 8,
                  bottom: 8,
                  child: Material(
                    color: ColorsApp.i.blue400,
                    shape: const CircleBorder(),
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () {
                        final double basePrice = double.tryParse(price
                                .replaceAll('R\$', '')
                                .replaceAll(',', '.')) ??
                            0.0;

                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          builder: (BuildContext context) {
                            return AddProductModal(
                              productName: title,
                              imagePath: imagePath,
                              basePrice: basePrice,
                            );
                          },
                        );
                      },
                      child: const SizedBox(
                        width: 36,
                        height: 36,
                        child: Icon(
                          Icons.add,
                          color: Colors.white,
                          size: 22,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: ColorsApp.i.green200,
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(12),
              ),
            ),
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  price,
                  style: TextStyles.i.textBold.copyWith(
                    fontSize: 14,
                    color: ColorsApp.i.green900,
                  ),
                ),
                const SizedBox(
                  height: 4,
                ),
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyles.i.textRegular.copyWith(
                    fontSize: 12,
                    height: 1.2,
                    color: ColorsApp.i.green800,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
