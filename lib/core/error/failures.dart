abstract class Failure {
  final String message;

  const Failure(this.message);
}

class ServerFailure extends Failure {
  const ServerFailure(super.message);

  const ServerFailure.unauthorized() : super('Tu sesión expiró o no es válida.');
}

class CacheFailure extends Failure {
  const CacheFailure(super.message);
}

class UnknownFailure extends Failure {
  const UnknownFailure() : super('Ocurrió un error inesperado.');
}
