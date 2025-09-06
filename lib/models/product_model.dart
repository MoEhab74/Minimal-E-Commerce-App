import 'package:store_app/models/rating_model.dart';

class ProductModel {
  final String id;
  final String title;
  final double price;
  final String image;
  final String description;
  final String category;
  final RatingModel? rate;

  ProductModel({
    required this.id,
    required this.title,
    required this.price,
    required this.image,
    required this.description,
    required this.category,
    this.rate,
  });

  factory ProductModel.fromJson(json) {
    return ProductModel(
      id: json['id'].toString(),
      title: json['title'],
      // if the price was double or int it will be converted to string first and then parsed to double
      price: double.parse(json['price'].toString()),
      image: json['image'],
      description: json['description'],
      category: json['category'],
      // json['rating'] it's a Map (json data) so we need to convert it to RatingModel
      rate: json['rating'] != null
          ? RatingModel.fromJson(json['rating'])
          : null,
    );
  }
}
