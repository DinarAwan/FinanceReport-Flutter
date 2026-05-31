class UserModel {
  final String email;
  final String role;

  UserModel({
    required this.email,
    required this.role,
  });

  bool get isAdmin => role == 'admin';
  bool get isUser => role == 'user';
}