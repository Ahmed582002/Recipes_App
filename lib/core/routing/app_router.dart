import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:recipe_app/core/api/dio_consumer.dart';
import 'package:recipe_app/core/routing/routes.dart';
import 'package:recipe_app/features/auth/data/auth_repo.dart';
import 'package:recipe_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:recipe_app/features/auth/presentation/screens/login_screen.dart';
import 'package:recipe_app/features/auth/presentation/screens/signup_screen.dart';
import 'package:recipe_app/features/cat_details/data/repo/category_details_repo.dart';
import 'package:recipe_app/features/cat_details/presentation/cubit/category_details_cubit.dart';
import 'package:recipe_app/features/cat_details/presentation/screens/category_details_screen.dart';
import 'package:recipe_app/features/favorites/data/repo/favorite_repo.dart';
import 'package:recipe_app/features/favorites/presentation/cubit/favorite_list_cubit.dart';
import 'package:recipe_app/features/home/presentation/cubit/main_cubit.dart';
import 'package:recipe_app/features/home/presentation/screens/main_screen.dart';
import 'package:recipe_app/features/profile/data/repo/profile_repo.dart';
import 'package:recipe_app/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:recipe_app/features/recipe_details/data/repo/recipe_details_repo.dart';
import 'package:recipe_app/features/recipe_details/presentation/cubit/recipe_details_cubit.dart';
import 'package:recipe_app/features/recipe_details/presentation/screens/recipe_details_screen.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoute.login:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => AuthCubit(AuthRepo()),
            child: LoginScreen(),
          ),
        );

      case AppRoute.signup:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => AuthCubit(AuthRepo()),
            child: const SignUpScreen(),
          ),
        );

      case AppRoute.main:
        return MaterialPageRoute(
          builder: (_) => MultiBlocProvider(
            providers: [
              BlocProvider<MainCubit>(create: (context) => MainCubit()),

              BlocProvider(create: (_) => ProfileCubit(ProfileRepo())),

              BlocProvider(create: (_) => FavoriteListCubit(FavoriteRepo())),
            ],
            child: const MainScreen(),
          ),
        );

      case AppRoute.categoryDetails:
        final categoryName = settings.arguments as String;

        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => CategoryDetailsCubit(
              CategoryDetailsRepo(DioConsumer(dio: Dio())),
            )..getCategoryMeals(categoryName),

            child: CategoryDetailsScreen(categoryName: categoryName),
          ),
        );

      case AppRoute.recipeDetails:
        final mealId = settings.arguments as String;

        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) =>
                RecipeDetailsCubit(RecipeDetailsRepo(DioConsumer(dio: Dio())))
                  ..getRecipeDetails(mealId),

            child: RecipeDetailsScreen(mealId: mealId),
          ),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(body: Center(child: Text("No route found"))),
        );
    }
  }
}
