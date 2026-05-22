abstract class FavoriteState {}

class FavoriteInitial extends FavoriteState {}

class FavoriteLoading extends FavoriteState {}

class FavoriteUpdated extends FavoriteState {
  final bool isFavorite;

  FavoriteUpdated(this.isFavorite);
}

class FavoriteFailure extends FavoriteState {
  final String message;

  FavoriteFailure(this.message);
}
