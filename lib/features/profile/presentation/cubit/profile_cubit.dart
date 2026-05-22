import 'package:bloc/bloc.dart';
import 'package:recipe_app/features/profile/data/repo/profile_repo.dart';
import 'package:recipe_app/features/profile/presentation/cubit/profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final ProfileRepo repo;

  ProfileCubit(this.repo) : super(ProfileInitial());

  Future<void> getUserData() async {
    emit(ProfileLoading());

    final result = await repo.getUserData();

    result.fold(
      (failure) => emit(ProfileFailure(failure.message)),
      (user) => emit(ProfileSuccess(user)),
    );
  }
}
