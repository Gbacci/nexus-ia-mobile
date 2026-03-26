import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/auth_entity.dart';

abstract class AuthRepository {
  /// Inicia o fluxo OAuth2 com GitHub e retorna os dados do usuário autenticado.
  Future<Either<Failure, AuthEntity>> loginWithGithub();

  /// Recupera os dados de autenticação cacheados no armazenamento seguro.
  Future<Either<Failure, AuthEntity>> getCachedAuth();

  /// Remove os dados de autenticação do armazenamento seguro.
  Future<void> logout();
}
