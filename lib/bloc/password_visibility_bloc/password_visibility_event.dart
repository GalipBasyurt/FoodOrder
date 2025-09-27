part of 'password_visibility_bloc.dart';

abstract class PasswordVisibilityEvent extends Equatable {
  const PasswordVisibilityEvent();
}

class ShowPassword extends PasswordVisibilityEvent {
  final String? field;
  const ShowPassword(this.field);
  @override
  // TODO: implement props
  List<Object?> get props => [field];
}
