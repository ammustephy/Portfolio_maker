import 'package:flutter_test/flutter_test.dart';
import 'package:airotrack/models/showfolio_models.dart';
import 'package:airotrack/features/auth/domain/auth_state.dart';
import 'package:airotrack/core/network/api_client.dart';
import 'package:airotrack/features/auth/domain/usecases/login_usecase.dart';
import 'package:airotrack/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:airotrack/features/auth/data/datasources/auth_remote_datasource.dart';

void main() {
  group('SHOWFOLIO Model & Auth State Unit Tests', () {
    test('AuthState initial state is unauthenticated', () {
      final authState = AuthState();
      expect(authState.isLoggedIn, false);
      expect(authState.userName, null);
    });

    test('AuthState login updates user details and authentication flag', () {
      final authState = AuthState();
      authState.login('Alex Chen', 'alex@example.com');
      expect(authState.isLoggedIn, true);
      expect(authState.userName, 'Alex Chen');
      expect(authState.userEmail, 'alex@example.com');
    });

    test('AuthState logout resets authentication flag', () {
      final authState = AuthState();
      authState.login('Alex Chen', 'alex@example.com');
      authState.logout();
      expect(authState.isLoggedIn, false);
      expect(authState.userName, null);
    });

    test('ShowfolioData static collections contain valid entries', () {
      expect(ShowfolioData.showcaseProfiles.length, equals(4));
      expect(ShowfolioData.steps.length, equals(3));
      expect(ShowfolioData.templates.length, equals(5));
      expect(ShowfolioData.professions.length, equals(8));
      expect(ShowfolioData.monthlyPricing.length, equals(3));
      expect(ShowfolioData.yearlyPricing.length, equals(3));
    });

    test('Pro Tier is marked as popular with trial CTA', () {
      final proTier = ShowfolioData.monthlyPricing.firstWhere((tier) => tier.name == 'Pro');
      expect(proTier.isPopular, isTrue);
      expect(proTier.price, equals('\$12'));
    });

    test('LoginUseCase validates email format and password length', () {
      final useCase = LoginUseCase(
        repository: AuthRepositoryImpl(
          remoteDataSource: AuthRemoteDataSourceImpl(apiClient: ApiClient()),
        ),
      );

      expect(() => useCase.execute(email: 'invalid-email', password: '123'), throwsA(isA<Exception>()));
    });
  });
}
