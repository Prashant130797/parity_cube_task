class Serverexceptions implements Exception {
  final String message;
  Serverexceptions(this.message);
}

class NetworkException implements Exception {
  final String message;
  NetworkException(this.message);
}