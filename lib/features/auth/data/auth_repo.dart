import 'package:dartz/dartz.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/services/supabase_service.dart';

class AuthRepo {
  Future<Either<Failure, String>> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final response = await SupabaseService.client.auth.signUp(
        email: email,
        password: password,
      );

      final user = response.user;

      if (user == null) {
        return left(Failure("User creation failed"));
      }

      await SupabaseService.client.from('users').insert({
        "id": user.id,
        "name": name,
        "email": email,
      });

      return right("Account Created Successfully");
    } on AuthException catch (e) {
      return left(Failure(e.message));
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

  Future<Either<Failure, String>> signIn({
    required String email,
    required String password,
  }) async {
    try {
      await SupabaseService.client.auth.signInWithPassword(
        email: email,
        password: password,
      );

      return right("Login Success");
    } on AuthException catch (e) {
      return left(Failure(e.message));
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

  Future<void> signOut() async {
    await SupabaseService.client.auth.signOut();
  }
}
