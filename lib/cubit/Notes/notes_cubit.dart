import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'notes_state.dart';

class NotesCubit extends Cubit<NotesState> {
  NotesCubit() : super(NoteInitial());

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> loadNotes(String chatName) async {
    emit(NoteLoading());
    try {
      final prefs = await SharedPreferences.getInstance();
      List<String> notes = prefs.getStringList('$chatName-notes') ?? [];
      emit(NoteLoaded(notes));
    } catch (e) {
      emit(NoteError(e.toString()));
    }
  }

  Future<void> saveNote(String note, String chatName) async {
    try {
      await _saveNoteToLocal(note, chatName);
      if (_auth.currentUser != null) {
        await _syncNotesWithFirestore(chatName);
      }
      emit(NoteAdded([note]));
    } catch (e) {
      emit(NoteError(e.toString()));
    }
  }

  Future<void> updateNoteAt(int index, String note, String chatName) async {
    try {
      await _updateNoteInLocal(index, note, chatName);
      if (_auth.currentUser != null) {
        await _syncNotesWithFirestore(chatName);
      }
      emit(NoteUpdated([note]));
    } catch (e) {
      emit(NoteError(e.toString()));
    }
  }

  Future<void> deleteNoteAt(int index, String chatName) async {
    try {
      await _deleteNoteFromLocal(index, chatName);
      if (_auth.currentUser != null) {
        await _syncNotesWithFirestore(chatName);
      }
      emit(NoteDeleted([index.toString()]));
    } catch (e) {
      emit(NoteError(e.toString()));
    }
  }

  Future<void> _saveNoteToLocal(String note, String chatName) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> notes = prefs.getStringList('$chatName-notes') ?? [];
    notes.add(note);
    await prefs.setStringList('$chatName-notes', notes);
  }

  Future<void> _updateNoteInLocal(
      int index, String note, String chatName) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> notes = prefs.getStringList('$chatName-notes') ?? [];
    notes[index] = note;
    await prefs.setStringList('$chatName-notes', notes);
  }

  Future<void> _deleteNoteFromLocal(int index, String chatName) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> notes = prefs.getStringList('$chatName-notes') ?? [];
    notes.removeAt(index);
    await prefs.setStringList('$chatName-notes', notes);
  }

  Future<void> _syncNotesWithFirestore(String chatName) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> notes = prefs.getStringList('$chatName-notes') ?? [];
    await _firestore
        .collection('users')
        .doc(_auth.currentUser!.uid)
        .collection('chats')
        .doc(chatName)
        .set({'notes': notes}, SetOptions(merge: true));
  }

  Future<void> checkUserStatus(String chatName) async {
    await loadNotes(chatName);
    if (_auth.currentUser != null) {
      await _syncNotesWithFirestore(chatName);
    }
  }
}
