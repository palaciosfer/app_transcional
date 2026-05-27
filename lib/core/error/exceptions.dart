class ServerException implements Exception {
  final String message;
  final int? statusCode;

  const ServerException({
    required this.message,
    this.statusCode,
  });

  const ServerException.unauthorized()
      : message = 'No autorizado. Inicia sesión nuevamente.',
        statusCode = 401;

  @override
  String toString() => 'ServerException(statusCode: $statusCode, message: $message)';
}

class CacheException implements Exception {
  final String message;

  const CacheException({required this.message});

  const CacheException.emptyToken() : message = 'No existe un token guardado.';

  @override
  String toString() => 'CacheException(message: $message)';
}
