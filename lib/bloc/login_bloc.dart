import 'package:flutter_bloc/flutter_bloc.dart';

class LoginEvent {}

class LoginSubmitted extends LoginEvent {
  final String email;
  final String password;
  LoginSubmitted(this.email, this.password);
}

class LoginState {
  final bool isLoading;
  final String? error;
  final bool isSuccess;
  LoginState({this.isLoading = false, this.error, this.isSuccess = false});
}

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(LoginState()) {
    on<LoginSubmitted>((event, emit) async {
      emit(LoginState(isLoading: true));
      await Future.delayed(Duration(seconds: 2));

      if (_isValidEmail(event.email) && _isValidPassword(event.password)) {
        emit(LoginState(isSuccess: true));
      } else {
        emit(LoginState(error: 'Invalid email or password'));
      }
    });
  }

  static bool _isValidEmail(String email) {
    final regex = RegExp(r'test@mail.com');
    return regex.hasMatch(email);
  }

  static bool _isValidPassword(String password) {
    final regex = RegExp(r'123456789');
    return regex.hasMatch(password);
  }
}
