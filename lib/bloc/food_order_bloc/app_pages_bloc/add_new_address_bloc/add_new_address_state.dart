part of 'add_new_address_bloc.dart';

abstract class AddNewAddressState extends Equatable {
  final int? selectedIndexData;
  const AddNewAddressState(this.selectedIndexData);
}

class AddNewAddressInitial extends AddNewAddressState {
  const AddNewAddressInitial(int selectedIndex) : super(selectedIndex);

  @override
  List<Object> get props => [selectedIndexData!];
}
