import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:recipe_app/core/routing/routes.dart';
import 'package:recipe_app/features/favorites/presentation/cubit/favorite_list_cubit.dart';
import 'package:recipe_app/features/favorites/presentation/cubit/favorite_list_state.dart';

import '../../data/repo/favorite_repo.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => FavoriteListCubit(FavoriteRepo())..getFavorites(),

      child: Scaffold(
        appBar: AppBar(title: const Text("Favorites")),

        body: BlocBuilder<FavoriteListCubit, FavoriteListState>(
          builder: (context, state) {
            if (state is FavoriteListLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is FavoriteListFailure) {
              return Center(child: Text(state.message));
            }

            if (state is FavoriteListSuccess) {
              if (state.favorites.isEmpty) {
                return const Center(child: Text("No favorites yet"));
              }

              return GridView.builder(
                padding: const EdgeInsets.all(16),

                itemCount: state.favorites.length,

                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,

                  crossAxisSpacing: 16,

                  mainAxisSpacing: 16,

                  childAspectRatio: 0.8,
                ),

                itemBuilder: (context, index) {
                  final recipe = state.favorites[index];

                  return GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(
                        context,

                        AppRoute.recipeDetails,

                        arguments: recipe.mealId,
                      );
                    },

                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),

                        image: DecorationImage(
                          image: NetworkImage(recipe.mealImage),

                          fit: BoxFit.cover,
                        ),
                      ),

                      child: Container(
                        padding: const EdgeInsets.all(12),

                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),

                          gradient: LinearGradient(
                            begin: Alignment.topCenter,

                            end: Alignment.bottomCenter,

                            colors: [
                              Colors.transparent,

                              Colors.black.withOpacity(0.8),
                            ],
                          ),
                        ),

                        alignment: Alignment.bottomLeft,

                        child: Text(
                          recipe.mealName,

                          maxLines: 2,

                          overflow: TextOverflow.ellipsis,

                          style: const TextStyle(
                            color: Colors.white,

                            fontSize: 18,

                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              );
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}
