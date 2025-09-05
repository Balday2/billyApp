


class AppException implements Exception {
  String? code;
  String message;
  String? details;
  int? status;

  AppException({ this.code,  required this.message, this.details, this.status});

  dynamic error() => this;
}


class FetchDataException extends AppException {

  FetchDataException(String details, int status, [message = "Erreur lors de la communication"]) : super(
    code: "Fetch-Data",
    message: message,
    details: details,
    status: status,
  );
}

class InvalideInputException extends AppException {
  InvalideInputException(String details, int status, [message = "Invalid input provided"]) : super(
    code: "Invalid-Input",
    message: message,
    details: details,
    status: status,
  );
}
class BadRequestException extends AppException {
  BadRequestException(String details, int status, [message = "Bad request to the server"]) : super(
    code: "Bad-Request",
    message: message,
    details: details,
    status: status,
  );
}
class UnauthorisedException extends AppException {
  UnauthorisedException(String details, int status, [message = "Demande non autorisée ou informations d'identification invalides"]) : super(
    code: "Unauthorised",
    message: message,
    details: details,
    status: status,
  );
}
class AuthenticationException extends AppException {
  AuthenticationException(String details, int status, [message = "L'authentification a échoué ou a expiré"]) : super(
    code: "Auth-failed",
    message: message,
    details: details,
    status: status,
  );
}
class TimeoutExceptionx extends AppException {
  TimeoutExceptionx(String details, int status, [message = "Une exception de délai d'attente s'est produite"]) : super(
    code: "Timeout",
    message: message,
    details: details,
    status: status,
  );
}