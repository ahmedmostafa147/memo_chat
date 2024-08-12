part of 'chats_cubit.dart';

abstract class ChatsState {
  
}

class ChatInitial extends ChatsState {
  
}

class ChatLoading extends ChatsState {
  
}

class ChatLoaded extends ChatsState {
  final List<String> chats;
  ChatLoaded(this.chats);
}

class ChatError extends ChatsState {
  final String error;
  ChatError(this.error);
}

class ChatAdded extends ChatsState {
  final List<String> chats;
  ChatAdded(this.chats);
}

class ChatDeleted extends ChatsState {
  final List<String> chats;
  ChatDeleted(this.chats);
}

class ChatUpdated extends ChatsState {
  final List<String> chats;
  ChatUpdated(this.chats);
}




