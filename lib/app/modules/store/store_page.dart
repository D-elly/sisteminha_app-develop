import 'package:flutter/material.dart';

import '../../core/ui/helpers/size_extensions.dart';
import '../../core/ui/styles/colors_app.dart';
import '../../core/ui/styles/text_styles.dart';
import '../../core/ui/widgets/sisteminha_app_search_text_field.dart';
import '../../data/products.dart';
import 'widgets/product_card.dart';

class StorePage extends StatefulWidget {
  const StorePage({super.key});

  @override
  State<StorePage> createState() => _StorePageState();
}

class _StorePageState extends State<StorePage> {
  List<Map<String, dynamic>> filteredProducts = mockProducts;

  void _filterProducts(String query) {
    setState(() {
      if (query.isEmpty) {
        filteredProducts = mockProducts;
      } else {
        filteredProducts = mockProducts
            .where((product) =>
                product["title"].toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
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
              SisteminhaAppSearchTextField(
                onChanged: _filterProducts,
                hintText: 'Buscar em rações',
              ),
              const SizedBox(
                height: 12,
              ),
              Visibility(
                visible: filteredProducts.isEmpty,
                child: SizedBox(
                  height: context.percentHeight(.58),
                  child: Center(
                    child: Text(
                      'Nenhum resultado encontrado',
                      style: TextStyles.i.textBold.copyWith(
                        fontSize: 20,
                        color: ColorsApp.i.primary,
                      ),
                    ),
                  ),
                ),
              ),
              GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.7,
                ),
                itemCount: filteredProducts.length,
                itemBuilder: (context, index) {
                  final product = filteredProducts[index];
                  return ProductCard(
                    imagePath: product["imagePath"],
                    title: product["title"],
                    price: "R\$ ${product["price"]}",
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
