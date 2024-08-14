import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';
part 'chat_notes_state.dart';

class ChatNotesCubit extends Cubit<ChatNotesState> {
  ChatNotesCubit() : super(ChatNotesInitial());

  // Load all chats and notes for each chat
  Future<void> loadChatAndNotes(String? chatName) async {
    emit(ChatNotesLoading());
    try {
      final prefs = await SharedPreferences.getInstance();
      List<String> chats = prefs.getStringList('chatNames') ?? [];

      Map<String, List<String>> notesMap = {};

      // Load notes for each chat
      for (String chat in chats) {
        List<String> notes = prefs.getStringList('$chat-notes') ?? [];
        notesMap[chat] = notes;
      }

      emit(ChatNotesLoaded(chats: chats, notesMap: notesMap));
    } catch (e) {
      emit(ChatNotesError(e.toString()));
    }
  }

  // Save a new chat and reload all chats and notes
  Future<void> saveChat(String chatName) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      List<String> chats = prefs.getStringList('chatNames') ?? [];
      if (!chats.contains(chatName)) {
        chats.add(chatName);
        await prefs.setStringList('chatNames', chats);
      }
      await loadChatAndNotes(null); // Reload all chats and notes
    } catch (e) {
      emit(ChatNotesError(e.toString()));
    }
  }

  // Save a note to a specific chat and reload notes for this chat
  Future<void> saveNote(String note, String chatName) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      List<String> notes = prefs.getStringList('$chatName-notes') ?? [];
      String timestamp =
          DateFormat('hh:mm a').format(DateTime.now()); // تنسيق الوقت
      notes.add('$note|$timestamp'); // حفظ الملاحظة مع الوقت
      await prefs.setStringList('$chatName-notes', notes);
      await loadChatAndNotes(chatName); // Reload all chats and notes
    } catch (e) {
      emit(ChatNotesError(e.toString()));
    }
  }

  String getLastNoteTime(List<String> notes) {
    if (notes.isNotEmpty) {
      String lastNote = notes.last;
      return lastNote.split('|').last; // استخراج الوقت من الملاحظة
    }
    return '';
  }

  // Delete a specific chat and its notes
  Future<void> deleteChat(String chatName) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      List<String> chats = prefs.getStringList('chatNames') ?? [];
      chats.remove(chatName);
      await prefs.setStringList('chatNames', chats);
      await prefs.remove('$chatName-notes');
      await loadChatAndNotes(null); // Reload all chats and notes
    } catch (e) {
      emit(ChatNotesError(e.toString()));
    }
  }

  // Update a chat name and reload all chats and notes
  Future<void> updateChatName(String oldChatName, String newChatName) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      List<String> chats = prefs.getStringList('chatNames') ?? [];
      int index = chats.indexOf(oldChatName);
      if (index != -1) {
        chats[index] = newChatName;
        await prefs.setStringList('chatNames', chats);

        // Update the notes associated with the chat
        List<String> notes = prefs.getStringList('$oldChatName-notes') ?? [];
        await prefs.remove('$oldChatName-notes');
        await prefs.setStringList('$newChatName-notes', notes);
      }
      await loadChatAndNotes(null); // Reload all chats and notes
    } catch (e) {
      emit(ChatNotesError(e.toString()));
    }
  }

  // Delete a specific note in a chat and reload notes for this chat
  Future<void> deleteNote(String chatName, int noteIndex) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      List<String> notes = prefs.getStringList('$chatName-notes') ?? [];
      if (noteIndex < notes.length) {
        notes.removeAt(noteIndex);
        await prefs.setStringList('$chatName-notes', notes);
        await loadChatAndNotes(chatName); // Reload all chats and notes
      }
    } catch (e) {
      emit(ChatNotesError(e.toString()));
    }
  }

  // Update a specific note in a chat and reload notes for this chat
  Future<void> updateNote(
      String chatName, int noteIndex, String newNote) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      List<String> notes = prefs.getStringList('$chatName-notes') ?? [];
      if (noteIndex < notes.length) {
        notes[noteIndex] = newNote;
        await prefs.setStringList('$chatName-notes', notes);
        await loadChatAndNotes(chatName); // Reload all chats and notes
      }
    } catch (e) {
      emit(ChatNotesError(e.toString()));
    }
  }
}
