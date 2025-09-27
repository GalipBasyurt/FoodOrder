part of 'add_new_address_bloc.dart';

abstract class AddNewAddressEvent extends Equatable {
  const AddNewAddressEvent();
}

class TabSelectedIndex extends AddNewAddressEvent {
  final int? index;
  const TabSelectedIndex(this.index);

  @override
  // TODO: implement props
  List<Object?> get props => [index];
}
