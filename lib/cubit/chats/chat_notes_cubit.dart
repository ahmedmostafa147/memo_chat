import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'chat_notes_state.dart';
class ChatNotesCubit extends Cubit<ChatNotesState> {
  ChatNotesCubit() : super(ChatNotesInitial());

  // Load all chats and notes for a specific chat
  Future<void> loadChatAndNotes(String? chatName) async {
    emit(ChatNotesLoading());
    try {
      final prefs = await SharedPreferences.getInstance();
      List<String> chats = prefs.getStringList('chatNames') ?? [];
      List<String> notes = [];
      if (chatName != null) {
        notes = prefs.getStringList('$chatName-notes') ?? [];
      }
      emit(ChatNotesLoaded(chats: chats, notes: notes));
    } catch (e) {
      emit(ChatNotesError(e.toString()));
    }
  }

  // Save a new chat and reload all chats
  Future<void> saveChat(String chatName) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      List<String> chats = prefs.getStringList('chatNames') ?? [];
      if (!chats.contains(chatName)) {
        chats.add(chatName);
        await prefs.setStringList('chatNames', chats);
      }
      await loadChatAndNotes(null);  // Reload all chats
    } catch (e) {
      emit(ChatNotesError(e.toString()));
    }
  }

  // Save a note to a specific chat
  Future<void> saveNote(String note, String chatName) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      List<String> notes = prefs.getStringList('$chatName-notes') ?? [];
      notes.add(note);
      await prefs.setStringList('$chatName-notes', notes);
      await loadChatAndNotes(chatName);  // Reload notes for this chat
    } catch (e) {
      emit(ChatNotesError(e.toString()));
    }
  }
}
