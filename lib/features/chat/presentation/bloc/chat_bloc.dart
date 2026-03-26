import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/message_entity.dart';
import '../../domain/usecases/send_message_usecase.dart';
import 'chat_event.dart';
import 'chat_state.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final SendMessageUseCase sendMessageUseCase;

  // Mantém a lista de mensagens na memória no Bloc
  final List<MessageEntity> _messages = [];

  ChatBloc({required this.sendMessageUseCase}) : super(ChatInitial()) {
    on<OnSendMessage>(_onSendMessage);
  }

  Future<void> _onSendMessage(OnSendMessage event, Emitter<ChatState> emit) async {
    // Adiciona a mensagem do usuário imediatamente
    _messages.add(
      MessageEntity(
        text: event.message,
        isUser: true,
        timestamp: DateTime.now(),
      ),
    );

    // Emite estado de loading, caso a UI precise mostrar que o bot está "digitando"
    emit(ChatLoading());

    // Chamada do UseCase com repositoryId opcional
    final failureOrMessage = await sendMessageUseCase(
      SendMessageParams(
        message: event.message,
        repositoryId: event.repositoryId,
      ),
    );

    failureOrMessage.fold(
      (failure) {
        emit(const ChatError(errorMessage: 'Ocorreu um erro no servidor.'));
      },
      (aiMessage) {
        _messages.add(aiMessage);
        // Emite uma nova instância da lista para engatilhar a reconstrução de estado no BLoC
        emit(ChatSuccess(messages: List.from(_messages)));
      },
    );
  }
}
