part of 'emojibloc_bloc.dart';

abstract class EmojiblocEvent extends Equatable {
  const EmojiblocEvent();
}

class EmojiSelectedEvent extends EmojiblocEvent {
  final int index;
  const EmojiSelectedEvent(this.index);

  @override
  // TODO: implement props
  List<Object?> get props => [index];
}
