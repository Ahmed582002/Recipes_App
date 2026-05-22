import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:recipe_app/core/routing/routes.dart';
import 'package:recipe_app/core/services/supabase_service.dart';
import 'package:recipe_app/core/shared/widgets/custom_button.dart';
import 'package:recipe_app/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:recipe_app/features/profile/presentation/cubit/profile_state.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();

    context.read<ProfileCubit>().getUserData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profile"), centerTitle: true),

      body: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) {
          if (state is ProfileLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is ProfileFailure) {
            return Center(child: Text(state.error));
          }

          if (state is ProfileSuccess) {
            return Padding(
              padding: const EdgeInsets.all(20),

              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    CircleAvatar(
                      radius: 50,

                      backgroundColor: Colors.blue.withOpacity(0.1),

                      child: const Icon(
                        Icons.person,
                        size: 55,
                        color: Colors.blue,
                      ),
                    ),

                    const SizedBox(height: 25),

                    Text(
                      state.user.name,

                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      state.user.email,

                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey.shade700,
                      ),
                    ),

                    const SizedBox(height: 40),

                    CustomButton(
                      text: "Logout",

                      onPressed: () async {
                        await SupabaseService.client.auth.signOut();

                        Navigator.pushNamedAndRemoveUntil(
                          context,
                          AppRoute.login,
                          (route) => false,
                        );
                      },
                    ),
                  ],
                ),
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}
