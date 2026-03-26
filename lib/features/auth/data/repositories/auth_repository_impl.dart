import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/auth_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_data_source.dart';
import '../datasources/github_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final GithubRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, AuthEntity>> loginWithGithub() async {
    try {
      final authModel = await remoteDataSource.loginWithGithub();
      // Persiste no armazenamento seguro
      await localDataSource.saveAuth(authModel);
      return Right(authModel);
    } on ServerException {
      return Left(ServerFailure());
    } on AuthException catch (e) {
      return Left(AuthFailure(message: e.message ?? 'Falha na autenticação'));
    } catch (e) {
      return Left(AuthFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, AuthEntity>> getCachedAuth() async {
    try {
      final authModel = await localDataSource.getAuth();
      return Right(authModel);
    } on CacheException {
      return Left(CacheFailure());
    }
  }

  @override
  Future<void> logout() async {
    await localDataSource.deleteAuth();
  }
}
