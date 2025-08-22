class Failure {
  final String message;
  final Object? cause;
  final int? code; // ใช้เก็บ HTTP status ถ้ามี
  const Failure(this.message, {this.cause, this.code});
  @override
  String toString() => 'Failure($message, code=$code, cause=$cause)';
}