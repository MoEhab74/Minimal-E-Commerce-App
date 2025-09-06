import 'package:store_app/helper/api.dart';

class GetAllCategoriesService {
  final Api _api = Api();
  // GetAllCategories method
  Future<List<dynamic>> getAllCategories() async {
    // Fetching data from the API and decoding it to JSON of its type List<dynamic> or Map<String, dynamic> depending on the API response
    List<dynamic> jsonDataList = await _api.get(
      url: 'https://fakestoreapi.com/products/categories',
    );
    // Get the data from the response
    return jsonDataList;
  }
}
