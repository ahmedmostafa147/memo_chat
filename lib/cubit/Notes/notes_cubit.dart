import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

part 'notes_state.dart';

class NotesCubit extends Cubit<NotesState> {
  NotesCubit() : super(NoteInitial());

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Load notes and chat names from SharedPreferences
  Future<void> loadNotes() async {
    emit(NoteLoading()); // Indicate that loading is in progress
    try {
      final prefs = await SharedPreferences.getInstance();
      List<String> notes = prefs.getStringList('notes') ?? [];
      emit(NoteLoaded(notes)); // Emit loaded state with notes
    } catch (e) {
      emit(NoteError(e.toString())); // Emit error state if loading fails
    }
  }

  // Save chat name and note based on authentication status
  Future<void> saveChatAndNote(String chatName, String note) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> notes = prefs.getStringList('notes') ?? [];

    final chatWithNote = '$chatName: $note';

    try {
      if (_auth.currentUser != null) {
        // User is authenticated, save to Firebase and SharedPreferences
        await _firestore
            .collection('users')
            .doc(_auth.currentUser!.uid)
            .collection('chats')
            .doc(chatName)
            .set({
          'notes': FieldValue.arrayUnion([note]),
        }, SetOptions(merge: true));

        notes.add(chatWithNote);
        await prefs.setStringList('notes', notes);
      } else {
        // User is not authenticated, save to SharedPreferences only
        notes.add(chatWithNote);
        await prefs.setStringList('notes', notes);
      }
      emit(NoteAdded(notes)); // Emit note added state
    } catch (e) {
      emit(NoteError(e.toString())); // Emit error state if saving fails
    }
  }

  // Delete a note by index
  Future<void> deleteNoteAt(int index) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      List<String> notes = prefs.getStringList('notes') ?? [];
      notes.removeAt(index);
      await prefs.setStringList('notes', notes);
      emit(NoteDeleted(notes)); // Emit note deleted state
    } catch (e) {
      emit(NoteError(e.toString())); // Emit error state if deletion fails
    }
  }

  // Check user status and load notes
  Future<void> checkUserStatus() async {
    await loadNotes();
  }
}
