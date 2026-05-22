import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/favorite_model.dart';

import '../../data/repo/favorite_repo.dart';

import 'favorite_state.dart';

class FavoriteCubit extends Cubit<FavoriteState> {
  final FavoriteRepo repo;

  FavoriteCubit(this.repo) : super(FavoriteInitial());

  bool isFavorite = false;

  Future<void> checkFavorite(String mealId) async {
    emit(FavoriteLoading());

    try {
      isFavorite = await repo.isFavorite(mealId);

      emit(FavoriteUpdated(isFavorite));
    } catch (e) {
      emit(FavoriteFailure(e.toString()));
    }
  }

  Future<void> toggleFavorite(FavoriteModel favorite) async {
    try {
      if (isFavorite) {
        await repo.removeFavorite(favorite.mealId);

        isFavorite = false;
      } else {
        await repo.addFavorite(favorite);

        isFavorite = true;
      }

      emit(FavoriteUpdated(isFavorite));
    } catch (e) {
      emit(FavoriteFailure(e.toString()));
    }
  }
}
