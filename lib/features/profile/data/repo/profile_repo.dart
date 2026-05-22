import 'package:dartz/dartz.dart';
import 'package:recipe_app/core/errors/failure.dart';
import 'package:recipe_app/core/services/supabase_service.dart';
import 'package:recipe_app/features/profile/data/model/user_model.dart';

class ProfileRepo {
  Future<Either<Failure, UserModel>> getUserData() async {
    try {
      final userId = SupabaseService.client.auth.currentUser!.id;

      final response = await SupabaseService.client
          .from('users')
          .select()
          .eq('id', userId)
          .single();

      final user = UserModel.fromJson(response);

      return right(user);
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }
}
