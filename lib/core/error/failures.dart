abstract class Failure {
  final String message;
  Failure(this.message);
}

class ServerFailure extends Failure {
  ServerFailure(super.message);
}

class DataParsingFailure extends Failure {
  DataParsingFailure(super.message);
}