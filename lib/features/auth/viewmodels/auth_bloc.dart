import 'package:flutter_bloc/flutter_bloc.dart';
import '../services/auth_service.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthService _authService;

  AuthBloc(this._authService) : super(AuthInitial()) {
    on<AuthLoginRequested>(_onLoginRequested);
    on<AuthRegisterRequested>(_onRegisterRequested);
    on<AuthForgotPasswordRequested>(_onForgotPasswordRequested);
    on<AuthVerificationRequested>(_onVerificationRequested);
  }

  Future<void> _onLoginRequested(
    AuthLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      await _authService.login(event.email, event.password);
      emit(AuthSuccess());
    } catch (error) {
      final message = error is AuthException ? error.message : 'Login failed. Please try again.';
      emit(AuthFailure(message));
    }
  }

  Future<void> _onRegisterRequested(
    AuthRegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      await _authService.register(event.name, event.email, event.password);
      emit(AuthSuccess());
    } catch (error) {
      final message = error is AuthException ? error.message : 'Registration failed. Please try again.';
      emit(AuthFailure(message));
    }
  }

  Future<void> _onForgotPasswordRequested(
    AuthForgotPasswordRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      await _authService.forgotPassword(event.email);
      emit(AuthSuccess());
    } catch (error) {
      final message = error is AuthException ? error.message : 'Password reset failed. Please try again.';
      emit(AuthFailure(message));
    }
  }

  Future<void> _onVerificationRequested(
    AuthVerificationRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      await _authService.verifyCode(event.code);
      emit(AuthSuccess());
    } catch (error) {
      final message = error is AuthException ? error.message : 'Verification failed. Please try again.';
      emit(AuthFailure(message));
    }
  }
}
