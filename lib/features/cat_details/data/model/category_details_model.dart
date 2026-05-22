class CategoryDetailsModel {
  final String id;
  final String name;
  final String image;
  final String area;
  final String country;

  CategoryDetailsModel({
    required this.id,
    required this.name,
    required this.image,
    required this.area,
    required this.country,
  });

  factory CategoryDetailsModel.fromJson(Map<String, dynamic> json) {
    return CategoryDetailsModel(
      id: json['idMeal'],
      name: json['strMeal'],
      image: json['strMealThumb'],
      area: json['strArea'] ?? '',
      country: json['strCountry'] ?? '',
    );
  }
}
