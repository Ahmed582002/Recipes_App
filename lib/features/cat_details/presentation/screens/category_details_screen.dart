import 'package:dio/dio.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:recipe_app/core/routing/routes.dart';

import '../../../../core/api/dio_consumer.dart';

import '../../data/repo/category_details_repo.dart';

import '../cubit/category_details_cubit.dart';
import '../cubit/category_details_state.dart';

class CategoryDetailsScreen extends StatelessWidget {
  final String categoryName;

  const CategoryDetailsScreen({super.key, required this.categoryName});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          CategoryDetailsCubit(CategoryDetailsRepo(DioConsumer(dio: Dio())))
            ..getCategoryMeals(categoryName),

      child: Scaffold(
        appBar: AppBar(title: Text(categoryName)),

        body: BlocBuilder<CategoryDetailsCubit, CategoryDetailsState>(
          builder: (context, state) {
            if (state is CategoryDetailsLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is CategoryDetailsFailure) {
              return Center(child: Text(state.message));
            }

            if (state is CategoryDetailsSuccess) {
              return GridView.builder(
                padding: const EdgeInsets.all(16),

                itemCount: state.meals.length,

                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.72,
                ),

                itemBuilder: (context, index) {
                  final meal = state.meals[index];

                  return GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        AppRoute.recipeDetails,
                        arguments: meal.id,
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),

                        image: DecorationImage(
                          image: NetworkImage(meal.image),

                          fit: BoxFit.cover,
                        ),
                      ),

                      child: Container(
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

                        padding: const EdgeInsets.all(12),

                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,

                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Text(
                              meal.name,

                              maxLines: 2,

                              overflow: TextOverflow.ellipsis,

                              style: const TextStyle(
                                color: Colors.white,

                                fontSize: 18,

                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 4),

                            Text(
                              meal.area,

                              style: const TextStyle(
                                color: Colors.white70,

                                fontSize: 14,
                              ),
                            ),
                          ],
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
