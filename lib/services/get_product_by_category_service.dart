import 'package:store_app/helper/api.dart';
import 'package:store_app/models/product_model.dart';

class GetProductByCategoryService {
  final Api _api = Api();
  // GetAllProducts method
  Future<List<ProductModel>> getProductByCategory({
    required String categoryName,
  }) async {
    // List to hold the products
    List<ProductModel> productsList = [];
    // Fetching data from the API and decoding it to JSON of it's type List<dynamic> or Map<String, dynamic> depending on the API response
    List<dynamic> jsonData = await _api.get(
      url: 'https://fakestoreapi.com/products/category/$categoryName',
    );
    // Convert the JSON data to ProductModel objects
    // each element in jsonData is a Map (json data) so we can model it to ProductModel
    for (var product in jsonData) {
      productsList.add(ProductModel.fromJson(product));
    }
    return productsList;
  }
}
