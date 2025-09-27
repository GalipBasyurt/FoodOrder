part of 'payment_option_bloc.dart';

abstract class PaymentOptionEvent extends Equatable {
  const PaymentOptionEvent();
  @override
  List<Object?> get props => [];
}

class SelectPaymentOption extends PaymentOptionEvent {
  final int index;
  const SelectPaymentOption(this.index);

  @override
  List<Object?> get props => [index];
}

class ClearPaymentOptions extends PaymentOptionEvent {}
