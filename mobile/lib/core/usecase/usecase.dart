import 'package:techev/core/error/failures.dart';

/// Lightweight sealed Result type avoiding external functional dependencies.
sealed class Result<T> {
  const Result();

  bool get isSuccess => this is Success<T>;
  bool get isFailure => this is FailureResult<T>;
}

final class Success<T> extends Result<T> {
  const Success(this.data);

  final T data;
}

final class FailureResult<T> extends Result<T> {
  const FailureResult(this.failure);

  final Failure failure;
}

/// Base contract for single-purpose application use cases.
abstract interface class UseCase<Output, Params> {
  Future<Result<Output>> call(Params params);
}

/// Marker parameter for use cases requiring no arguments.
final class NoParams {
  const NoParams();
}
