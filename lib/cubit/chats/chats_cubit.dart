import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'chats_state.dart';

class ChatCubit extends Cubit<ChatsState> {
  ChatCubit() : super(ChatInitial());

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> loadChats() async {
    emit(ChatLoading());
    try {
      final prefs = await SharedPreferences.getInstance();
      List<String> chats = prefs.getStringList('chatNames') ?? [];
      emit(ChatLoaded(chats));
    } catch (e) {
      emit(ChatError(e.toString()));
    }
  }

  Future<void> saveChat(String chatName) async {
    try {
      await _saveChatToLocal(chatName);
      if (_auth.currentUser != null) {
        await _saveChatToFirestore(chatName);
      }
      emit(ChatAdded([chatName]));
    } catch (e) {
      emit(ChatError(e.toString()));
    }
  }

  Future<void> deleteChatAt(int index) async {
    try {
      String chatName = await _deleteChatFromLocal(index);
      if (_auth.currentUser != null) {
        await _deleteChatFromFirestore(chatName);
      }
      emit(ChatDeleted([chatName]));
    } catch (e) {
      emit(ChatError(e.toString()));
    }
  }

  Future<void> _saveChatToLocal(String chatName) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> chats = prefs.getStringList('chatNames') ?? [];
    chats.add(chatName);
    await prefs.setStringList('chatNames', chats);
  }

  Future<void> _saveChatToFirestore(String chatName) async {
    await _firestore
        .collection('users')
        .doc(_auth.currentUser!.uid)
        .collection('chats')
        .doc(chatName)
        .set({'chatName': chatName}, SetOptions(merge: true));
  }

  Future<String> _deleteChatFromLocal(int index) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> chats = prefs.getStringList('chatNames') ?? [];
    String chatName = chats.removeAt(index);
    await prefs.setStringList('chatNames', chats);
    return chatName;
  }

  Future<void> _deleteChatFromFirestore(String chatName) async {
    await _firestore
        .collection('users')
        .doc(_auth.currentUser!.uid)
        .collection('chats')
        .doc(chatName)
        .delete();
  }

  Future<void> checkUserStatus() async {
    await loadChats();
  }
}
