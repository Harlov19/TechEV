/// Base typed failure returned across repository and use-case boundaries.
sealed class Failure {
  const Failure(this.message);

  final String message;
}

final class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'Unable to connect to server.']);
}

final class CacheFailure extends Failure {
  const CacheFailure([super.message = 'Unable to read local data.']);
}

final class NotFoundFailure extends Failure {
  const NotFoundFailure([super.message = 'Requested resource was not found.']);
}

final class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}
