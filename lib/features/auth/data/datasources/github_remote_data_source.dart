import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_web_auth_2/flutter_web_auth_2.dart';

import '../../../../core/error/exceptions.dart';
import '../models/auth_model.dart';

abstract class GithubRemoteDataSource {
  /// Abre o navegador para OAuth2 do GitHub, captura o [code],
  /// envia ao backend e retorna o [AuthModel] com o access_token.
  Future<AuthModel> loginWithGithub();
}

class GithubRemoteDataSourceImpl implements GithubRemoteDataSource {
  final http.Client client;
  final String baseUrl;
  final String githubClientId;

  GithubRemoteDataSourceImpl({
    required this.client,
    required this.baseUrl,
    required this.githubClientId,
  });

  @override
  Future<AuthModel> loginWithGithub() async {
    // 1. Monta a URL de autorização do GitHub
    final authorizationUrl = Uri.https(
      'github.com',
      '/login/oauth/authorize',
      {
        'client_id': githubClientId,
        'scope': 'repo,user',
        'redirect_uri': 'nexusia://callback',
      },
    );

    // 2. Abre o browser e aguarda o redirect com o code
    final resultUrl = await FlutterWebAuth2.authenticate(
      url: authorizationUrl.toString(),
      callbackUrlScheme: 'nexusia',
    );

    // 3. Extrai o code do callback URL
    final code = Uri.parse(resultUrl).queryParameters['code'];
    if (code == null || code.isEmpty) {
      throw const AuthException('Código de autorização não recebido do GitHub.');
    }

    // 4. Envia o code para o backend trocar pelo access_token
    final response = await client.post(
      Uri.parse('$baseUrl/auth/github/callback'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'code': code}),
    );

    if (response.statusCode == 200) {
      final jsonBody = json.decode(response.body) as Map<String, dynamic>;
      return AuthModel.fromJson(jsonBody);
    } else {
      throw const ServerException('Falha ao trocar o código pelo token.');
    }
  }
}
