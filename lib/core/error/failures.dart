class Failures {
  final String message;

  Failures(this.message);
}

class ValidationFailure extends Failures {
  ValidationFailure(super.message);
}

abstract class NetworkFailure {
  final String message;
  NetworkFailure(this.message);
}

class ServerFailure extends NetworkFailure {
  ServerFailure(super.message);
}

class ConnectionFailure extends NetworkFailure {
  ConnectionFailure(super.message);
}
