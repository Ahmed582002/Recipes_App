import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:recipe_app/core/constants/color.dart';
import 'package:recipe_app/features/favorites/data/models/favorite_model.dart';
import 'package:recipe_app/features/favorites/data/repo/favorite_repo.dart';
import 'package:recipe_app/features/favorites/presentation/cubit/favorite_cubit.dart';
import 'package:recipe_app/features/favorites/presentation/cubit/favorite_state.dart';

import '../cubit/recipe_details_cubit.dart';

import '../cubit/recipe_details_state.dart';

class RecipeDetailsScreen extends StatelessWidget {
  final String mealId;

  const RecipeDetailsScreen({super.key, required this.mealId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => FavoriteCubit(FavoriteRepo())..checkFavorite(mealId),
      child: Scaffold(
        body: BlocBuilder<RecipeDetailsCubit, RecipeDetailsState>(
          builder: (context, state) {
            if (state is RecipeDetailsLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is RecipeDetailsFailure) {
              return Center(child: Text(state.message));
            }

            if (state is RecipeDetailsSuccess) {
              final recipe = state.recipe;

              return CustomScrollView(
                slivers: [
                  SliverAppBar(
                    expandedHeight: 300,

                    pinned: true,

                    actions: [
                      BlocBuilder<FavoriteCubit, FavoriteState>(
                        builder: (context, state) {
                          final cubit = context.read<FavoriteCubit>();

                          return IconButton(
                            onPressed: () {
                              cubit.toggleFavorite(
                                FavoriteModel(
                                  mealId: recipe.id,

                                  mealName: recipe.name,

                                  mealImage: recipe.image,
                                ),
                              );
                            },

                            icon: Icon(
                              cubit.isFavorite
                                  ? Icons.favorite
                                  : Icons.favorite_border,

                              color: Colors.red,
                            ),
                          );
                        },
                      ),
                    ],

                    flexibleSpace: FlexibleSpaceBar(
                      background: Image.network(
                        recipe.image,

                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(16),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Row(
                            children: [
                              Chip(label: Text(recipe.category)),

                              const SizedBox(width: 10),

                              Chip(
                                label: Text(
                                  recipe.area,
                                  style: TextStyle(color: AppColors.primary),
                                ),
                                backgroundColor: AppColors.primary.withValues(
                                  alpha: 0.1,
                                ),
                              ),
                            ],
                          ),

                          Text(
                            recipe.name,

                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 15),

                          const Text(
                            "Ingredients",

                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 12),

                          ...recipe.ingredients.map((item) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 6),

                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.check_circle,
                                    size: 20,
                                    color: AppColors.primary,
                                  ),

                                  const SizedBox(width: 10),

                                  Expanded(child: Text(item["ingredient"]!)),

                                  Text(item["measure"]!),
                                ],
                              ),
                            );
                          }),

                          const SizedBox(height: 24),

                          const Text(
                            "Instructions",

                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 12),

                          Text(
                            recipe.instructions,

                            style: const TextStyle(height: 1.6),
                          ),

                          const SizedBox(height: 50),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}
