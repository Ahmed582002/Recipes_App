import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:recipe_app/features/favorites/presentation/screen/favorites_screen.dart';
import 'package:recipe_app/features/home/presentation/cubit/main_cubit.dart';
import 'package:recipe_app/features/home/presentation/cubit/main_state.dart';
import 'package:recipe_app/features/home/presentation/screens/categories_screen.dart';
import 'package:recipe_app/features/home/presentation/widgets/navbar.dart';
import 'package:recipe_app/features/profile/presentation/screens/profile_screen.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MainCubit(),

      child: BlocBuilder<MainCubit, MainState>(
        builder: (context, state) {
          final cubit = context.read<MainCubit>();

          //! screens list
          final screens = [
            CategoriesScreen(),
            FavoritesScreen(),
            ProfileScreen(),
          ];

          return Scaffold(
            body: screens[cubit.currentIndex],

            bottomNavigationBar: CustomBottomNavBar(
              currentIndex: cubit.currentIndex,

              onTap: (index) {
                cubit.changeIndex(index);
              },
            ),
          );
        },
      ),
    );
  }
}
