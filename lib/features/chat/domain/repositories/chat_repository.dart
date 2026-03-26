import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/message_entity.dart';

abstract class ChatRepository {
  Future<Either<Failure, MessageEntity>> sendMessage(
    String message, {
    String? repositoryId,
  });
}

