part of 'password_visibility_bloc.dart';

class PasswordVisibilityState extends Equatable {
  final bool isObscured;
  final bool confirmObscured;

  const PasswordVisibilityState({
    required this.isObscured,
    required this.confirmObscured,
  });

  PasswordVisibilityState copyWith({
    bool? isObscured,
    bool? confirmObscured,
  }) {
    return PasswordVisibilityState(
      isObscured: isObscured ?? this.isObscured,
      confirmObscured: confirmObscured ?? this.confirmObscured,
    );
  }

  @override
  List<Object?> get props => [isObscured, confirmObscured];
}
