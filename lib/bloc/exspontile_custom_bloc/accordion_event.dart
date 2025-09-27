part of 'accordion_bloc.dart';

abstract class AccordionEvent extends Equatable {
  const AccordionEvent();
}

class ToggleAccordionItem extends AccordionEvent {
  final int index;
  ToggleAccordionItem(this.index);

  @override
  // TODO: implement props
  List<Object?> get props => [index];
}
