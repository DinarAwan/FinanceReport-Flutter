import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/user_model.dart';

class AuthState {
  final UserModel? user;
  final bool isLoading;
  final String? errorMessage;

  const AuthState({
    this.user,
    this.isLoading = false,
    this.errorMessage,
  });

  bool get isLoggedIn => user != null;

  AuthState copyWith({
    UserModel? user,
    bool? isLoading,
    String? errorMessage,
    bool clearUser = false,
    bool clearError = false,
  }) {
    return AuthState(
      user: clearUser ? null : user ?? this.user,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }
}

final authProvider = NotifierProvider<AuthController, AuthState>(
  AuthController.new,
);

class AuthController extends Notifier<AuthState> {
  @override
  AuthState build() {
    return const AuthState();
  }

  Future<void> login({
    required String email,
    required String password,
  }) async {
    state = state.copyWith(
      isLoading: true,
      clearError: true,
    );

    await Future.delayed(const Duration(seconds: 1));

    if (email == 'admin@mail.com' && password == '123456') {
      state = AuthState(
        user: UserModel(email: email, role: 'admin'),
        isLoading: false,
      );
      return;
    }

    if (email == 'user@mail.com' && password == '123456') {
      state = AuthState(
        user: UserModel(email: email, role: 'user'),
        isLoading: false,
      );
      return;
    }

    state = const AuthState(
      isLoading: false,
      errorMessage: 'Email atau password salah',
    );
  }

  void logout() {
    state = const AuthState();
  }
}