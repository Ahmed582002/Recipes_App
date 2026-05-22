import 'package:dartz/dartz.dart';
import '../../../../core/api/api_consumer.dart';
import '../../../../core/api/end_ponits.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failure.dart';
import '../models/category_model.dart';

class CategoriesRepo {
  final ApiConsumer api;

  CategoriesRepo(this.api);

  Future<Either<Failure, List<CategoryModel>>> getCategories() async {
    try {
      final response = await api.get(EndPoint.categories);

      final List<CategoryModel> categories = (response['categories'] as List)
          .map((e) => CategoryModel.fromJson(e))
          .toList();

      return Right(categories);
    } on ServerException catch (e) {
      return Left(Failure(e.errModel.errorMessage));
    }
  }
}
