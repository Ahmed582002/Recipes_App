import 'package:recipe_app/features/cat_details/data/model/category_details_model.dart';

abstract class CategoryDetailsState {}

class CategoryDetailsInitial extends CategoryDetailsState {}

class CategoryDetailsLoading extends CategoryDetailsState {}

class CategoryDetailsSuccess extends CategoryDetailsState {
  final List<CategoryDetailsModel> meals;

  CategoryDetailsSuccess(this.meals);
}

class CategoryDetailsFailure extends CategoryDetailsState {
  final String message;

  CategoryDetailsFailure(this.message);
}
