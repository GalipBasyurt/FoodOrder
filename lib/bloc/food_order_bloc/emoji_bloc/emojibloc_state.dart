part of 'emojibloc_bloc.dart';

class EmojiblocState extends Equatable {
  final int selectedIndex;

  EmojiblocState({required this.selectedIndex});

  EmojiblocState copyWith({int? selectedIndex}) {
    return EmojiblocState(
      selectedIndex: selectedIndex ?? this.selectedIndex,
    );
  }

  @override
  // TODO: implement props
  List<Object?> get props => [selectedIndex];
}
