part of 'chat_bloc.dart';

@immutable
class ChatState {
  final List<ChatMessage> messages;

  ChatState({required this.messages});

  ChatState copyWith({List<ChatMessage>? messages}) {
    return ChatState(messages: messages ?? this.messages);
  }
}
