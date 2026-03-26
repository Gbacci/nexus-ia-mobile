import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/auth_entity.dart';
import '../repositories/auth_repository.dart';

class LoginWithGithubUseCase {
  final AuthRepository repository;

  LoginWithGithubUseCase(this.repository);

  Future<Either<Failure, AuthEntity>> call() async {
    return await repository.loginWithGithub();
  }
}
