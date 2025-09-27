import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'accordion_event.dart';
part 'accordion_state.dart';

class AccordionBloc extends Bloc<AccordionEvent, AccordionState> {
  AccordionBloc() : super(AccordionState(null)) {
    on<AccordionEvent>((event, emit) {
      // TODO: implement event handler
    });

    on<ToggleAccordionItem>((event, emit) {
      final currentIndex = state.expandedIndex;
      if (currentIndex == event.index) {
        emit(const AccordionState(null)); // Collapse if same index
      } else {
        emit(AccordionState(event.index)); // Expand selected index
      }
    });
  }
}
