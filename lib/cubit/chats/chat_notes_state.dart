part of 'chat_notes_cubit.dart';

abstract class ChatNotesState {}

class ChatNotesInitial extends ChatNotesState {}

class ChatNotesLoading extends ChatNotesState {}

class ChatNotesLoaded extends ChatNotesState {
  final List<String> chats;
  final List<String> notes;
  
  ChatNotesLoaded({required this.chats, required this.notes});
}

class ChatNotesError extends ChatNotesState {
  final String error;
  ChatNotesError(this.error);
}
