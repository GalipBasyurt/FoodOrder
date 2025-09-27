import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../config.dart';

part 'payment_option_event.dart';
part 'payment_option_state.dart';

class PaymentOptionBloc extends Bloc<PaymentOptionEvent, PaymentOptionState> {
  PaymentOptionBloc() : super(PaymentOptionState()) {
    on<SelectPaymentOption>((event, emit) {
      emit(PaymentOptionState(selectedOption: event.index));
    });
    on<ClearPaymentOptions>((event, emit) {
      emit(PaymentOptionState(selectedOption: -1)); // or reset your list
    });
  }
}
