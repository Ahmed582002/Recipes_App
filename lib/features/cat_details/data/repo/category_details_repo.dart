import 'package:dartz/dartz.dart';
import 'package:recipe_app/features/cat_details/data/model/category_details_model.dart';
import '../../../../core/api/api_consumer.dart';
import '../../../../core/api/end_ponits.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failure.dart';

class CategoryDetailsRepo {
  final ApiConsumer api;

  CategoryDetailsRepo(this.api);

  Future<Either<Failure, List<CategoryDetailsModel>>> getCategoryMeals(
    String category,
  ) async {
    try {
      final response = await api.get(
        EndPoint.categoryDetails,

        queryParameters: {"c": category},
      );

      final List<CategoryDetailsModel> meals = (response['meals'] as List)
          .map((e) => CategoryDetailsModel.fromJson(e))
          .toList();

      return Right(meals);
    } on ServerException catch (e) {
      return Left(Failure(e.errModel.errorMessage));
    }
  }
}
