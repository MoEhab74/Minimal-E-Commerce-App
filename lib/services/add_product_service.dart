import 'package:store_app/helper/api.dart';
import 'package:store_app/models/product_model.dart';

class AddProductService {
  // AddProduct method
  Future<ProductModel> addProduct({
    required String title,
    required String price,
    required String category,
    required String description,
    required String image,
  }) async {
    Map<String, dynamic> data = await Api().post(
      url: 'https://fakestoreapi.com/products',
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
