import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_cached_auth_usecase.dart';
import '../../domain/usecases/login_with_github_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginWithGithubUseCase loginWithGithubUseCase;
  final GetCachedAuthUseCase getCachedAuthUseCase;
  final LogoutUseCase logoutUseCase;

  AuthBloc({
    required this.loginWithGithubUseCase,
    required this.getCachedAuthUseCase,
    required this.logoutUseCase,
  }) : super(AuthInitial()) {
    on<AuthCheckRequested>(_onAuthCheckRequested);
    on<AuthGithubLoginRequested>(_onGithubLoginRequested);
    on<AuthLogoutRequested>(_onLogoutRequested);
  }

  /// Ao abrir o app, verifica se há sessão salva.
  Future<void> _onAuthCheckRequested(
    AuthCheckRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(Authenticating());

    final failureOrAuth = await getCachedAuthUseCase();

    failureOrAuth.fold(
      (_) => emit(Unauthenticated()),
      (auth) => emit(Authenticated(auth: auth)),
    );
  }

  /// Usuário clicou em "Conectar com GitHub".
  Future<void> _onGithubLoginRequested(
    AuthGithubLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(Authenticating());

    final failureOrAuth = await loginWithGithubUseCase();

    failureOrAuth.fold(
      (failure) => emit(const AuthError(message: 'Falha ao conectar com o GitHub.')),
      (auth) => emit(Authenticated(auth: auth)),
    );
  }

  /// Usuário fez logout.
  Future<void> _onLogoutRequested(
    AuthLogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    await logoutUseCase();
    emit(Unauthenticated());
  }
}
