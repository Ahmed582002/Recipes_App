import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:recipe_app/core/constants/color.dart';
import 'package:recipe_app/core/routing/routes.dart';
import 'package:recipe_app/core/shared/functions/validator.dart';
import 'package:recipe_app/core/shared/widgets/custom_button.dart';
import 'package:recipe_app/core/shared/widgets/custom_textfield.dart';
import 'package:recipe_app/features/auth/presentation/cubit/auth_cubit.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final nameController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text("SignUp")),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: BlocConsumer<AuthCubit, AuthState>(
            listener: (context, state) {
              if (state is AuthSuccess) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.message)));

                Navigator.pushReplacementNamed(context, AppRoute.login);
              }

              if (state is AuthFailure) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.error)));
              }
            },
            builder: (context, state) {
              return Form(
                key: formKey,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),
                      Center(child: Image.asset("assets/images/logo_2.png")),
                      const SizedBox(height: 30),
                      const Text(
                        "Create Account",
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        "Start your learning journey today",
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 16,
                        ),
                      ),

                      const SizedBox(height: 20),

                      CustomTextField(
                        hintText: "Name",
                        prefixIcon: Icons.person_outline,
                        controller: nameController,
                        validator: (value) {
                          return validator(value ?? "", "name");
                        },
                      ),

                      const SizedBox(height: 20),

                      CustomTextField(
                        hintText: "Email",
                        prefixIcon: Icons.email_outlined,
                        controller: emailController,
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          return validator(value ?? "", "email");
                        },
                      ),

                      const SizedBox(height: 20),

                      CustomTextField(
                        hintText: "Password",
                        prefixIcon: Icons.lock_outline,
                        controller: passwordController,
                        isPassword: true,
                        validator: (value) {
                          return validator(value ?? "", "password");
                        },
                      ),

                      const SizedBox(height: 35),

                      state is AuthLoading
                          ? const Center(child: CircularProgressIndicator())
                          : CustomButton(
                              text: "Create Account",
                              onPressed: () {
                                if (formKey.currentState!.validate()) {
                                  context.read<AuthCubit>().signUp(
                                    name: nameController.text.trim(),
                                    email: emailController.text.trim(),
                                    password: passwordController.text.trim(),
                                  );
                                }
                              },
                            ),

                      const SizedBox(height: 25),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text("Already have an account?"),

                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: const Text(
                              "Login",
                              style: TextStyle(color: AppColors.primary),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
