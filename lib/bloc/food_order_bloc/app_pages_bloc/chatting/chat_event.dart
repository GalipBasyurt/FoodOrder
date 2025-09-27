part of 'chat_bloc.dart';

@immutable
abstract class ChatEvent {}

class SendMessageEvent extends ChatEvent {
  final String message;

  SendMessageEvent(this.message);
}

class SendFileEvent extends ChatEvent {
  final String filePath;
  final String fileName;

  SendFileEvent({required this.filePath, required this.fileName});
}
