import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repo/category_details_repo.dart';

import 'category_details_state.dart';

class CategoryDetailsCubit extends Cubit<CategoryDetailsState> {
  final CategoryDetailsRepo repo;

  CategoryDetailsCubit(this.repo) : super(CategoryDetailsInitial());

  Future<void> getCategoryMeals(String category) async {
    emit(CategoryDetailsLoading());

    final result = await repo.getCategoryMeals(category);

    result.fold(
      (failure) {
        emit(CategoryDetailsFailure(failure.message));
      },
      (meals) {
        emit(CategoryDetailsSuccess(meals));
      },
    );
  }
}
