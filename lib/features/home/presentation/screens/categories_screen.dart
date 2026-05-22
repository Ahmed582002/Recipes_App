import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:recipe_app/core/api/dio_consumer.dart';
import 'package:recipe_app/core/routing/routes.dart';

import 'package:recipe_app/features/home/data/models/category_model.dart';
import 'package:recipe_app/features/home/data/repo/categories_repo.dart';

import 'package:recipe_app/features/home/presentation/cubit/categories_cubit.dart';
import 'package:recipe_app/features/home/presentation/cubit/categories_state.dart';

import '../widgets/custom_search_bar.dart';
import '../widgets/see_more.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  final TextEditingController searchController = TextEditingController();

  List<CategoryModel> filteredCategories = [];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          CategoriesCubit(CategoriesRepo(DioConsumer(dio: Dio())))
            ..getCategories(),

      child: Scaffold(
        appBar: AppBar(title: const Text("Categories")),

        body: BlocBuilder<CategoriesCubit, CategoriesState>(
          builder: (context, state) {
            if (state is CategoriesLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is CategoriesFailure) {
              return Center(child: Text(state.message));
            }

            if (state is CategoriesSuccess) {
              final categories = searchController.text.isEmpty
                  ? state.categories
                  : filteredCategories;

              return Column(
                children: [
                  const SizedBox(height: 16),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),

                    child: CustomSearchBar(
                      controller: searchController,

                      text: "Search category",

                      onChanged: (value) {
                        setState(() {
                          filteredCategories = state.categories
                              .where(
                                (category) => category.name
                                    .toLowerCase()
                                    .contains(value.toLowerCase()),
                              )
                              .toList();
                        });
                      },
                    ),
                  ),

                  const SizedBox(height: 20),

                  SeeMore(text: "Categories", onTap: () {}),

                  const SizedBox(height: 20),

                  Expanded(
                    child: GridView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),

                      itemCount: categories.length,

                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 16,
                            childAspectRatio: 0.8,
                          ),

                      itemBuilder: (context, index) {
                        final category = categories[index];

                        return GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              AppRoute.categoryDetails,
                              arguments: category.name,
                            );
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),

                              image: DecorationImage(
                                image: NetworkImage(category.thumbnail),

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
                                    Colors.black.withOpacity(0.7),
                                  ],
                                ),
                              ),

                              padding: const EdgeInsets.all(12),

                              alignment: Alignment.bottomLeft,

                              child: Text(
                                category.name,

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
