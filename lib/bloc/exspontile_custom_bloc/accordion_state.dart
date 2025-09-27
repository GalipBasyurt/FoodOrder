part of 'accordion_bloc.dart';

class AccordionState extends Equatable {
  final int? expandedIndex;

  const AccordionState(this.expandedIndex);

  @override
  List<Object?> get props => [expandedIndex];
}
