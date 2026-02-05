/// Dependency Inversion: high-level login flow depends on this abstraction,
/// not on concrete implementation (e.g. API, print).
abstract interface class AuthRepository {
  Future<void> login(String username, String password, bool termsAgreed);
}
