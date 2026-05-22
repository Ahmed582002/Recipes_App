import 'package:bloc/bloc.dart';
import 'package:recipe_app/features/auth/data/auth_repo.dart';
part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepo authRepo;

  AuthCubit(this.authRepo) : super(AuthInitial());

  Future<void> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    emit(AuthLoading());

    final result = await authRepo.signUp(
      name: name,
      email: email,
      password: password,
    );

    result.fold(
      (failure) => emit(AuthFailure(failure.message)),
      (message) => emit(AuthSuccess(message)),
    );
  }

  Future<void> signIn({required String email, required String password}) async {
    emit(AuthLoading());

    final result = await authRepo.signIn(email: email, password: password);

    result.fold(
      (failure) => emit(AuthFailure(failure.message)),
      (message) => emit(AuthSuccess(message)),
    );
  }

  Future<void> signOut() async {
    await authRepo.signOut();

    emit(AuthInitial());
  }
}
