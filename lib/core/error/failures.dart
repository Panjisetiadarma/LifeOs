/// Abstraksi galat domain/aplikasi LifeOS (pure Dart).
sealed class Failure {
  const Failure(this.message);

  /// Pesan aman berbahasa Indonesia (tidak boleh memuat data sensitif/PII).
  final String message;

  @override
  String toString() => '$runtimeType($message)';
}

final class ValidationFailure extends Failure {
  const ValidationFailure(super.message, {this.fieldErrors = const {}});

  final Map<String, String> fieldErrors;
}

final class DatabaseFailure extends Failure {
  const DatabaseFailure(super.message);
}

final class NotFoundFailure extends Failure {
  const NotFoundFailure(super.message);
}

final class PermissionFailure extends Failure {
  const PermissionFailure(super.message);
}

final class UnexpectedFailure extends Failure {
  const UnexpectedFailure(super.message);
}
