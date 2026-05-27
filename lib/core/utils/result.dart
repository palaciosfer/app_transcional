sealed class Result<T> {
  const Result();

  R when<R>({
    required R Function(T data) success,
    required R Function(String message) error,
  }) {
    final current = this;
    if (current is Success<T>) {
      return success(current.data);
    }
    if (current is Error<T>) {
      return error(current.message);
    }
    throw StateError('Resultado no soportado');
  }
}

class Success<T> extends Result<T> {
  final T data;

  const Success(this.data);
}

class Error<T> extends Result<T> {
  final String message;

  const Error(this.message);
}
