import 'package:flutter_task1/core/domain/auth_repository.dart';

/// Concrete implementation of [AuthRepository].
/// Single Responsibility: perform login (e.g. API call); logging can be separate.
class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl();

  @override
  Future<void> login(String username, String password, bool termsAgreed) async {
    // In a real app: call API, validate, persist token.
    // Kept simple for demo.
    if (!termsAgreed) {
      throw StateError('Terms must be agreed');
    }
    // ignore: avoid_print
    print('AuthRepository: login attempted for user: $username');
  }
}
