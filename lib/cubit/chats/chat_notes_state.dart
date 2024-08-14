part of 'chat_notes_cubit.dart';

abstract class ChatNotesState {}

class ChatNotesInitial extends ChatNotesState {}

class ChatNotesLoading extends ChatNotesState {}

class ChatNotesLoaded extends ChatNotesState {
  final List<String> chats;
  final Map<String, List<String>> notesMap;

  ChatNotesLoaded({required this.chats, required this.notesMap});
}

class ChatNotesError extends ChatNotesState {
  final String error;

  ChatNotesError(this.error);
}