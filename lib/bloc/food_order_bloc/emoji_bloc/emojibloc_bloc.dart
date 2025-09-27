import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'emojibloc_event.dart';
part 'emojibloc_state.dart';

class EmojiblocBloc extends Bloc<EmojiblocEvent, EmojiblocState> {
  EmojiblocBloc() : super(EmojiblocState(selectedIndex: 0)) {
    on<EmojiblocEvent>((event, emit) {
      // TODO: implement event handler
    });
    on<EmojiSelectedEvent>((event, emit) {
      emit(state.copyWith(selectedIndex: event.index));
    });
  }
}
