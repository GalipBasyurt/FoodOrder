part of 'payment_option_bloc.dart';

class PaymentOptionState extends Equatable {
  final int? selectedOption;
  const PaymentOptionState({this.selectedOption});

  @override
  List<Object?> get props => [selectedOption];
}
