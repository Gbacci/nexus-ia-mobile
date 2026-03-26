import 'package:equatable/equatable.dart';
import '../../domain/entities/auth_entity.dart';

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

/// Estado inicial antes de qualquer verificação.
class AuthInitial extends AuthState {}

/// Verificando ou realizando autenticação.
class Authenticating extends AuthState {}

/// Autenticado com sucesso. Contém os dados do usuário.
class Authenticated extends AuthState {
  final AuthEntity auth;

  const Authenticated({required this.auth});

  @override
  List<Object?> get props => [auth];
}

/// Sem autenticação (primeiro acesso ou logout).
class Unauthenticated extends AuthState {}

/// Erro durante o fluxo de autenticação.
class AuthError extends AuthState {
  final String message;

  const AuthError({required this.message});

  @override
  List<Object?> get props => [message];
}
