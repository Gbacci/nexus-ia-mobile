import 'package:equatable/equatable.dart';

abstract class ChatEvent extends Equatable {
  const ChatEvent();

  @override
  List<Object?> get props => [];
}

class OnSendMessage extends ChatEvent {
  final String message;
  final String? repositoryId;

  const OnSendMessage({
    required this.message,
    this.repositoryId,
  });

  @override
  List<Object?> get props => [message, repositoryId];
}
