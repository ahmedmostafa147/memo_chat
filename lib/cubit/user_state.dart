part of 'user_cubit.dart';

@immutable
abstract class UserState {

}

class UserInitial extends UserState {

}

class UserLoading extends UserState {

}

class UserLoggedIn extends UserState {
  final User user;
  UserLoggedIn(this.user);
}

class UserLoggedOut extends UserState {

}

class UserError extends UserState {
  final String error;
  UserError(this.error);
}
