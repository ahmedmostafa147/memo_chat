part of 'notes_cubit.dart';

abstract class NotesState {}

class NoteInitial extends NotesState {}

class NoteLoading extends NotesState {}

class NoteLoaded extends NotesState {
  final List<String> notes;
  NoteLoaded(this.notes);
}

class NoteAdded extends NotesState {
  final List<String> notes;
  NoteAdded(this.notes);
}

class NoteUpdated extends NotesState {
  final List<String> notes;
  NoteUpdated(this.notes);
}

class NoteDeleted extends NotesState {
  final List<String> notes;
  NoteDeleted(this.notes);
}

class NoteError extends NotesState {
  final String error;
  NoteError(this.error);
}

class NoteSynced extends NotesState {
  final List<String> notes;
  NoteSynced(this.notes);
}
