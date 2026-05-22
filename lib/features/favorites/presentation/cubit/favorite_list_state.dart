import '../../data/models/favorite_model.dart';

abstract class FavoriteListState {}

class FavoriteListInitial extends FavoriteListState {}

class FavoriteListLoading extends FavoriteListState {}

class FavoriteListSuccess extends FavoriteListState {
  final List<FavoriteModel> favorites;

  FavoriteListSuccess(this.favorites);
}

class FavoriteListFailure extends FavoriteListState {
  final String message;

  FavoriteListFailure(this.message);
}
