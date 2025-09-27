import 'package:food_order/models/chat_message.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'chat_event.dart';
part 'chat_state.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  ChatBloc() : super(ChatState(messages: [])) {
    on<SendMessageEvent>((event, emit) {
      final newMessage = ChatMessage(
        message: event.message,
        isSender: true,
        time: DateTime.now(),
      );
      final updatedList = List<ChatMessage>.from(state.messages)
        ..add(newMessage);
      // Example: automatic receive message reply
      final autoReply = ChatMessage(
        message: "Got it: ${event.message}",
        isSender: false,
        time: DateTime.now(),
      );
      updatedList.add(autoReply);
      emit(state.copyWith(messages: updatedList));
    });
    on<SendFileEvent>((event, emit) {
      final fileMessage = ChatMessage(
        message: event.fileName,
        isSender: true,
        filePath: event.filePath,
        isFile: true,
        time: DateTime.now(),
      );
      emit(
        state.copyWith(messages: List.from(state.messages)..add(fileMessage)),
      );
    });
  }
}
