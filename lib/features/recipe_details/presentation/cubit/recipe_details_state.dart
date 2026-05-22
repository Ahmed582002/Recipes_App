import '../../data/models/recipe_details_model.dart';

abstract class RecipeDetailsState {}

class RecipeDetailsInitial extends RecipeDetailsState {}

class RecipeDetailsLoading extends RecipeDetailsState {}

class RecipeDetailsSuccess extends RecipeDetailsState {
  final RecipeDetailsModel recipe;

  RecipeDetailsSuccess(this.recipe);
}

class RecipeDetailsFailure extends RecipeDetailsState {
  final String message;

  RecipeDetailsFailure(this.message);
}
