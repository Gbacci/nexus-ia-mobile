import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/auth_entity.dart';
import '../repositories/auth_repository.dart';

class GetCachedAuthUseCase {
  final AuthRepository repository;

  GetCachedAuthUseCase(this.repository);

  Future<Either<Failure, AuthEntity>> call() async {
    return await repository.getCachedAuth();
  }
}
