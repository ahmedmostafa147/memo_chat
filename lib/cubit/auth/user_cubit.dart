import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

part 'user_state.dart';

class UserCubit extends Cubit<UserState> {
  UserCubit() : super(UserInitial());

  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<void> loginUser(String email, String password) async {
    try {
      emit(UserLoading());
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      emit(UserLoggedIn(userCredential.user!));
    } catch (e) {
      emit(UserError(e.toString()));
    }
  }

  Future<void> registerUser(String email, String password) async {
    try {
      emit(UserLoading());
      UserCredential userCredential =
          await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      emit(UserLoggedIn(userCredential.user!));
    } catch (e) {
      emit(UserError(e.toString()));
    }
  }

  Future<void> logoutUser() async {
    await _auth.signOut();
    emit(UserLoggedOut());
  }
}
