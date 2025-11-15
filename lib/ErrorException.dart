class NoEnterNetException implements Exception {}

class NonKnowErrorException implements Exception {
  String error_massage;
  NonKnowErrorException({required this.error_massage});
}

class EmptyDataException implements Exception {}

class NoAuthorizeException implements Exception {}

class ServerException implements Exception {}

class IncorrectUsernameOrPasswordException implements Exception {}