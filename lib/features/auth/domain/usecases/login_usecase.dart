import 'package:airotrack/features/auth/domain/repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase({required this.repository});

  Future<Map<String, dynamic>> execute({required String email, required String password}) async {
    if (email.isEmpty || !email.contains('@')) {
      throw Exception('Invalid email address format.');
    }
    if (password.length < 6) {
      throw Exception('Password must be at least 6 characters.');
    }

    return await repository.login(email: email, password: password);
  }
}
