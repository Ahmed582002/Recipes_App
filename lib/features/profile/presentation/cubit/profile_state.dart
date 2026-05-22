import 'package:recipe_app/features/profile/data/model/user_model.dart';

abstract class ProfileState {}

class ProfileInitial extends ProfileState {}

class ProfileLoading extends ProfileState {}

class ProfileSuccess extends ProfileState {
  final UserModel user;

  ProfileSuccess(this.user);
}

class ProfileFailure extends ProfileState {
  final String error;

  ProfileFailure(this.error);
}
