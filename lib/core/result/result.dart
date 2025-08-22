import '../errors/failure.dart';

sealed class Result<T> {
  const Result();
  R fold<R>(R Function(T) onOk, R Function(Failure) onErr) =>
      this is Ok<T> ? onOk((this as Ok<T>).value) : onErr((this as Err<T>).failure);
}
final class Ok<T> extends Result<T> { final T value; const Ok(this.value); }
final class Err<T> extends Result<T> { final Failure failure; const Err(this.failure); }