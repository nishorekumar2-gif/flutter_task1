import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter_task1/core/domain/auth_repository.dart';
import 'package:flutter_task1/core/di/app_providers.dart';
import 'package:flutter_task1/login/login_state.dart';

/// Single Responsibility: manages login form state only.
/// Dependency Inversion: depends on [AuthRepository] abstraction.
class LoginNotifier extends StateNotifier<LoginState> {
  LoginNotifier(this._authRepository) : super(LoginState());
  final AuthRepository _authRepository;

  void updateUsername(String value) {
    state = state.copyWith(username: value);
  }

  void updatePassword(String value) {
    state = state.copyWith(password: value);
  }

  void updateTC(bool isAgreed) {
    state = state.copyWith(isAgreed: isAgreed);
  }

  Future<void> login() async {
    final username = state.username ?? '';
    final password = state.password ?? '';
    final isAgreed = state.isAgreed ?? false;
    await _authRepository.login(username, password, isAgreed);
  }
}

final loginNotifierProvider = StateNotifierProvider<LoginNotifier, LoginState>((
  ref,
) {
  final authRepo = ref.watch(authRepositoryProvider);
  return LoginNotifier(authRepo);
});
