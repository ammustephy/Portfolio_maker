import 'package:airotrack/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:airotrack/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Map<String, dynamic>> login({required String email, required String password}) async {
    return await remoteDataSource.login(email, password);
  }

  @override
  Future<Map<String, dynamic>> register({required String name, required String email, required String password}) async {
    return {
      'user': {'id': 'usr_${DateTime.now().millisecondsSinceEpoch}', 'name': name, 'email': email},
      'token': 'mock_jwt_token_showfolio',
    };
  }

  @override
  Future<void> logout() async {
    // Clear tokens
  }
}
