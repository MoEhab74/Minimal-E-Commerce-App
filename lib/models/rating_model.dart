class RatingModel {
  final double rate;
  final int count;

  RatingModel({required this.rate, required this.count});

  factory RatingModel.fromJson(json) {
    return RatingModel(
      // convert the rate to string whatever is and if it was null set it with '0', 
      //then convert it to double and if it was null set it with 0.0
      rate: double.tryParse(json['rate']?.toString() ?? '0') ?? 0.0,
      count: json['count'] ?? 0,
    );
  }
}
