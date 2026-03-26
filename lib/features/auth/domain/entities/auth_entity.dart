import 'package:equatable/equatable.dart';

class AuthEntity extends Equatable {
  final String accessToken;
  final String username;
  final String avatarUrl;

  const AuthEntity({
    required this.accessToken,
    required this.username,
    required this.avatarUrl,
  });

  @override
  List<Object?> get props => [accessToken, username, avatarUrl];
}
