import 'package:store_app/helper/api.dart';
import 'package:store_app/models/product_model.dart';

class UpdateProductService {
  Future<ProductModel> updateProduct({
    required String id,
    required String title,
    required double price,
    required String category,
    required String description,
    required String image,
  }) async {
    Map<String, dynamic> data = await Api().put(
      url: 'https://fakestoreapi.com/products/$id',
      body: {
        "title": title,
        "price": price,
        "category": category,
        "description": description,
        "image": image,
      },
    );
    return ProductModel.fromJson(data);
  }
}