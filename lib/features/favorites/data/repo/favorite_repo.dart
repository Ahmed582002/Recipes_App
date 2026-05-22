import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/favorite_model.dart';

class FavoriteRepo {
  final supabase = Supabase.instance.client;

  Future<bool> isFavorite(String mealId) async {
    final user = supabase.auth.currentUser;

    if (user == null) return false;

    final response = await supabase
        .from("favorites")
        .select()
        .eq("user_id", user.id)
        .eq("meal_id", mealId);

    return response.isNotEmpty;
  }

  Future<void> addFavorite(FavoriteModel favorite) async {
    final user = supabase.auth.currentUser;

    if (user == null) return;

    await supabase.from("favorites").insert(favorite.toJson(user.id));
  }

  Future<void> removeFavorite(String mealId) async {
    final user = supabase.auth.currentUser;

    if (user == null) return;

    await supabase
        .from("favorites")
        .delete()
        .eq("user_id", user.id)
        .eq("meal_id", mealId);
  }

  Future<List<FavoriteModel>> getFavorites() async {
    final user = supabase.auth.currentUser;

    if (user == null) return [];

    final response = await supabase
        .from("favorites")
        .select()
        .eq("user_id", user.id);

    return response
        .map<FavoriteModel>((e) => FavoriteModel.fromJson(e))
        .toList();
  }
}
