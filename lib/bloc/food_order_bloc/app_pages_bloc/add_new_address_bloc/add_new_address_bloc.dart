import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../config.dart';

part 'add_new_address_event.dart';
part 'add_new_address_state.dart';

class AddNewAddressBloc extends Bloc<AddNewAddressEvent, AddNewAddressState> {
  AddNewAddressBloc() : super(AddNewAddressInitial(0)) {
    on<TabSelectedIndex>((event, emit) {
      emit(AddNewAddressInitial(event.index!));
    });
  }
}
