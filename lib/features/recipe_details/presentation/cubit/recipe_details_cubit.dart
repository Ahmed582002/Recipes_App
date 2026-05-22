import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repo/recipe_details_repo.dart';

import 'recipe_details_state.dart';

class RecipeDetailsCubit extends Cubit<RecipeDetailsState> {
  final RecipeDetailsRepo repo;

  RecipeDetailsCubit(this.repo) : super(RecipeDetailsInitial());

  Future<void> getRecipeDetails(String mealId) async {
    emit(RecipeDetailsLoading());

    final result = await repo.getRecipeDetails(mealId);

    result.fold(
      (failure) {
        emit(RecipeDetailsFailure(failure.message));
      },

      (recipe) {
        emit(RecipeDetailsSuccess(recipe));
      },
    );
  }
}
