import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../../../core/error/exceptions.dart';
import '../models/auth_model.dart';

abstract class AuthLocalDataSource {
  /// Salva os dados de autenticação no armazenamento seguro.
  Future<void> saveAuth(AuthModel auth);

  /// Recupera os dados de autenticação do armazenamento seguro.
  Future<AuthModel> getAuth();

  /// Remove os dados de autenticação do armazenamento seguro.
  Future<void> deleteAuth();

  /// Retorna o access_token armazenado, ou null se não existir.
  Future<String?> getToken();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final FlutterSecureStorage secureStorage;

  static const _authKey = 'NEXUS_AUTH_DATA';

  AuthLocalDataSourceImpl({required this.secureStorage});

  @override
  Future<void> saveAuth(AuthModel auth) async {
    final jsonString = json.encode(auth.toJson());
    await secureStorage.write(key: _authKey, value: jsonString);
  }

  @override
  Future<AuthModel> getAuth() async {
    final jsonString = await secureStorage.read(key: _authKey);
    if (jsonString == null || jsonString.isEmpty) {
      throw const CacheException('Nenhum dado de autenticação encontrado.');
    }

    final jsonMap = json.decode(jsonString) as Map<String, dynamic>;
    return AuthModel.fromJson(jsonMap);
  }

  @override
  Future<void> deleteAuth() async {
    await secureStorage.delete(key: _authKey);
  }

  @override
  Future<String?> getToken() async {
    try {
      final auth = await getAuth();
      return auth.accessToken;
    } on CacheException {
      return null;
    }
  }
}
