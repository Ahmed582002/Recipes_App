class RecipeDetailsModel {
  final String id;
  final String name;
  final String image;
  final String category;
  final String area;
  final String instructions;
  final String youtube;

  final List<Map<String, String>> ingredients;

  RecipeDetailsModel({
    required this.id,
    required this.name,
    required this.image,
    required this.category,
    required this.area,
    required this.instructions,
    required this.youtube,
    required this.ingredients,
  });

  factory RecipeDetailsModel.fromJson(Map<String, dynamic> json) {
    List<Map<String, String>> ingredients = [];

    for (int i = 1; i <= 20; i++) {
      final ingredient = json["strIngredient$i"];

      final measure = json["strMeasure$i"];

      if (ingredient != null && ingredient.toString().trim().isNotEmpty) {
        ingredients.add({
          "ingredient": ingredient,
          "measure": measure?.toString() ?? "",
        });
      }
    }

    return RecipeDetailsModel(
      id: json["idMeal"],
      name: json["strMeal"],
      image: json["strMealThumb"],
      category: json["strCategory"],
      area: json["strArea"],
      instructions: json["strInstructions"],
      youtube: json["strYoutube"] ?? "",
      ingredients: ingredients,
    );
  }
}
