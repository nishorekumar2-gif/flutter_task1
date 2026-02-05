class LoginState {
  final String? username;
  final String? password;
  final bool? isAgreed;
  const LoginState({this.username, this.password, this.isAgreed});

  LoginState copyWith({String? username, String? password, bool? isAgreed}) {
    return LoginState(
      username: username ?? this.username,
      password: password ?? this.password,
      isAgreed: isAgreed ?? this.isAgreed,
    );
  }
}
