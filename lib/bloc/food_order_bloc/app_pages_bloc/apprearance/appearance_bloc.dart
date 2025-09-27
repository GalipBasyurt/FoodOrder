import 'package:equatable/equatable.dart';
import 'package:food_order/bloc/food_order_bloc/app_pages_bloc/apprearance/appearance_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_order/bloc/food_order_bloc/app_pages_bloc/apprearance/appearance_state.dart';
import '../../../../config.dart';
part 'appearance_event.dart';

class AppearanceBloc extends Bloc<AppearanceEvent, AppearanceState> {
  AppearanceBloc() : super(const AppearanceInitial(-1, [])) {
    on<SelectTheme>((event, emit) {
      if (event.isMultiSelect) {
        // MULTI SELECT
        final current = List<int>.from(state.selectedIndexes);
        if (current.contains(event.index)) {
          current.remove(event.index);
        } else {
          current.add(event.index);
        }
        emit(AppearanceInitial(-1, current));
      } else {
        // SINGLE SELECT
        emit(AppearanceInitial(event.index, []));
      }
    });

    on<ClearIndex>((event, emit) {
      emit(const AppearanceInitial(-1, []));
    });
  }
}
