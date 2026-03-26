import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../../../core/error/exceptions.dart';
import '../models/message_model.dart';

abstract class ChatRemoteDataSource {
  Future<MessageModel> sendMessage(String message, {String? repositoryId});
}

class ChatRemoteDataSourceImpl implements ChatRemoteDataSource {
  final http.Client client;
  final String baseUrl;
  final Future<String?> Function() getToken;

  ChatRemoteDataSourceImpl({
    required this.client,
    required this.baseUrl,
    required this.getToken,
  });

  @override
  Future<MessageModel> sendMessage(String message, {String? repositoryId}) async {
    final token = await getToken();

    final headers = <String, String>{
      'Content-Type': 'application/json',
    };

    // Inclui o token de autenticação se disponível
    if (token != null && token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
    }

    // Monta o body com repository_id opcional
    final body = <String, dynamic>{
      'message': message,
    };
    if (repositoryId != null && repositoryId.isNotEmpty) {
      body['repository_id'] = repositoryId;
    }

    final response = await client.post(
      Uri.parse('$baseUrl/chat'),
      headers: headers,
      body: json.encode(body),
    );

    if (response.statusCode == 200) {
      return MessageModel.fromJson(json.decode(response.body));
    } else {
      throw const ServerException('Erro ao enviar mensagem.');
    }
  }
}
