import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

/// Disparado ao abrir o app para verificar se há token cacheado.
class AuthCheckRequested extends AuthEvent {}

/// Disparado quando o usuário clica em "Conectar com GitHub".
class AuthGithubLoginRequested extends AuthEvent {}

/// Disparado quando o usuário faz logout.
class AuthLogoutRequested extends AuthEvent {}
