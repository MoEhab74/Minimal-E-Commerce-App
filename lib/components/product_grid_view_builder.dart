import 'package:flutter/material.dart';
import 'package:store_app/components/custom_card.dart';
import 'package:store_app/models/product_model.dart';

class ProductsGridViewBuilder extends StatelessWidget {
  const ProductsGridViewBuilder({
    super.key,
    required this.products,
  });

  final List<ProductModel> products;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 32),
      child: GridView.builder(
        itemCount: products.length,
        clipBehavior: Clip.none,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.72,
          crossAxisSpacing: 0,
          mainAxisSpacing: 8,
        ),
        itemBuilder: (context, index) {
          // Passing the product data to CustomCard by using the ProductModel
          return CustomCard(product: products[index]);
        },
      ),
    );
  }
}
