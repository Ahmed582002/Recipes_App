import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:recipe_app/features/home/data/repo/categories_repo.dart';
import 'categories_state.dart';

class CategoriesCubit extends Cubit<CategoriesState> {
  final CategoriesRepo repo;

  CategoriesCubit(this.repo) : super(CategoriesInitial());

  Future<void> getCategories() async {
    emit(CategoriesLoading());

    final result = await repo.getCategories();

    result.fold(
      (failure) {
        emit(CategoriesFailure(failure.message));
      },
      (categories) {
        emit(CategoriesSuccess(categories));
      },
    );
  }
}
