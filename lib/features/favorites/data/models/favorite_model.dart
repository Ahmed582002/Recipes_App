class FavoriteModel {
  final String mealId;
  final String mealName;
  final String mealImage;

  FavoriteModel({
    required this.mealId,
    required this.mealName,
    required this.mealImage,
  });

  Map<String, dynamic> toJson(String userId) {
    return {
      "user_id": userId,
      "meal_id": mealId,
      "meal_name": mealName,
      "meal_image": mealImage,
    };
  }

  factory FavoriteModel.fromJson(Map<String, dynamic> json) {
    return FavoriteModel(
      mealId: json["meal_id"],
      mealName: json["meal_name"],
      mealImage: json["meal_image"],
    );
  }
}
