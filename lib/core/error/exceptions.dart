/// Exception thrown when a server request fails.
class ServerException implements Exception {
  final String? message;
  const ServerException([this.message]);

  @override
  String toString() => 'ServerException: ${message ?? 'Unknown server error'}';
}

/// Exception thrown when a local cache operation fails.
class CacheException implements Exception {
  final String? message;
  const CacheException([this.message]);

  @override
  String toString() => 'CacheException: ${message ?? 'Cache operation failed'}';
}

/// Exception thrown when an authentication operation fails.
class AuthException implements Exception {
  final String? message;
  const AuthException([this.message]);

  @override
  String toString() => 'AuthException: ${message ?? 'Authentication failed'}';
}
