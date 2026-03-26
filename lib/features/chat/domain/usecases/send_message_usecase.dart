import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../entities/message_entity.dart';
import '../repositories/chat_repository.dart';

class SendMessageUseCase {
  final ChatRepository repository;

  SendMessageUseCase(this.repository);

  Future<Either<Failure, MessageEntity>> call(SendMessageParams params) async {
    return await repository.sendMessage(
      params.message,
      repositoryId: params.repositoryId,
    );
  }
}

class SendMessageParams extends Equatable {
  final String message;
  final String? repositoryId;

  const SendMessageParams({
    required this.message,
    this.repositoryId,
  });

  @override
  List<Object?> get props => [message, repositoryId];
}
