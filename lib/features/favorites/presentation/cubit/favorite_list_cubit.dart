import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repo/favorite_repo.dart';

import 'favorite_list_state.dart';

class FavoriteListCubit extends Cubit<FavoriteListState> {
  final FavoriteRepo repo;

  FavoriteListCubit(this.repo) : super(FavoriteListInitial());

  Future<void> getFavorites() async {
    emit(FavoriteListLoading());

    try {
      final favorites = await repo.getFavorites();

      emit(FavoriteListSuccess(favorites));
    } catch (e) {
      emit(FavoriteListFailure(e.toString()));
    }
  }
}
