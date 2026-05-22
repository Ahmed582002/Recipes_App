import 'package:dartz/dartz.dart';

import 'package:recipe_app/core/api/api_consumer.dart';

import 'package:recipe_app/core/api/end_ponits.dart';

import 'package:recipe_app/core/errors/exceptions.dart';

import 'package:recipe_app/core/errors/failure.dart';

import '../models/recipe_details_model.dart';

class RecipeDetailsRepo {
  final ApiConsumer api;

  RecipeDetailsRepo(this.api);

  Future<Either<Failure, RecipeDetailsModel>> getRecipeDetails(
    String mealId,
  ) async {
    try {
      final response = await api.get(
        EndPoint.recipeDetails,

        queryParameters: {"i": mealId},
      );

      final meal = response["meals"][0];

      return Right(RecipeDetailsModel.fromJson(meal));
    } on ServerException catch (e) {
      return Left(
        Failure(e.errModel.errorMessage, statusCode: e.errModel.status),
      );
    }
  }
}
