import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:meta/meta.dart';

part 'logout_state.dart';

class LogoutCubit extends Cubit<LogoutState> {
  LogoutCubit() : super(LogoutInitial());

  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<void> logoutUser() async {
    try {
      emit(LogoutLoading());
      await _auth.signOut();
      emit(LogoutSuccess());
    } catch (e) {
      emit(LogoutFailure(
        error: e.toString(),
      ));
    }
  }
}
