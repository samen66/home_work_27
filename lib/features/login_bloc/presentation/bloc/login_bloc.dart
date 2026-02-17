import 'package:flutter_bloc/flutter_bloc.dart';
import 'login_event.dart';
import 'login_state.dart';

/// Bloc для управления формой логина с валидацией
///
/// Демонстрирует:
/// - Обработку событий (events)
/// - Валидацию email и пароля
/// - Состояния loading/success/error
/// - Предсказуемое управление состоянием
class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(const LoginState()) {
    on<LoginEmailChanged>(_onEmailChanged);
    on<LoginPasswordChanged>(_onPasswordChanged);
    on<LoginSubmitted>(_onSubmitted);
    on<LoginReset>(_onReset);
  }

  /// Обработка изменения email
  void _onEmailChanged(LoginEmailChanged event, Emitter<LoginState> emit) {
    final emailError = _validateEmail(event.email);
    emit(
      state.copyWith(
        email: event.email,
        emailError: emailError,
        isValid: _isFormValid(
          event.email,
          state.password,
          emailError,
          state.passwordError,
        ),
      ),
    );
  }

  /// Обработка изменения пароля
  void _onPasswordChanged(
    LoginPasswordChanged event,
    Emitter<LoginState> emit,
  ) {
    final passwordError = _validatePassword(event.password);
    emit(
      state.copyWith(
        password: event.password,
        passwordError: passwordError,
        isValid: _isFormValid(
          state.email,
          event.password,
          state.emailError,
          passwordError,
        ),
      ),
    );
  }

  /// Обработка отправки формы
  Future<void> _onSubmitted(
    LoginSubmitted event,
    Emitter<LoginState> emit,
  ) async {
    // Валидация перед отправкой
    final emailError = _validateEmail(state.email);
    final passwordError = _validatePassword(state.password);

    if (emailError != null || passwordError != null) {
      emit(
        state.copyWith(
          emailError: emailError,
          passwordError: passwordError,
          isValid: false,
        ),
      );
      return;
    }

    // Устанавливаем состояние загрузки
    emit(state.copyWith(status: LoginStatus.loading));

    // Имитация запроса к серверу
    await Future.delayed(const Duration(seconds: 2));

    // Имитация проверки логина
    if (state.email == 'user@example.com' && state.password == 'password123') {
      emit(state.copyWith(status: LoginStatus.success));
    } else {
      emit(state.copyWith(status: LoginStatus.error));
    }
  }

  /// Сброс формы
  void _onReset(LoginReset event, Emitter<LoginState> emit) {
    emit(const LoginState());
  }

  /// Валидация email
  String? _validateEmail(String email) {
    if (email.isEmpty) {
      return 'Email обязателен';
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(email)) {
      return 'Некорректный формат email';
    }
    return null;
  }

  /// Валидация пароля
  String? _validatePassword(String password) {
    if (password.isEmpty) {
      return 'Пароль обязателен';
    }
    if (password.length < 6) {
      return 'Пароль должен содержать минимум 6 символов';
    }
    return null;
  }

  /// Проверка валидности всей формы
  bool _isFormValid(
    String email,
    String password,
    String? emailError,
    String? passwordError,
  ) {
    return email.isNotEmpty &&
        password.isNotEmpty &&
        emailError == null &&
        passwordError == null;
  }
}
