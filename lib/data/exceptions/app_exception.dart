import 'package:seer_app/core/l10n/l10n_service.dart';

// ignore_for_file: prefer_typing_uninitialized_variables

class AppException implements Exception {
  final _message;
  final _prefix;

  AppException(this._message, this._prefix);

  @override
  String toString() {
    return "$_prefix$_message";
  }
}

class FetchDataException extends AppException {
  FetchDataException([String? message])
    : super(message, "${L10n.tr.errCommunication} \n");
}

class BadRequestException extends AppException {
  BadRequestException([String? message])
    : super(message, "${L10n.tr.errInvalidRequest} \n");
}

class UnauthorizedException extends AppException {
  UnauthorizedException([String? message])
    : super(message, L10n.tr.errUnauthorized);
}

class InvalidInputException extends AppException {
  InvalidInputException([String? message])
    : super(message, "${L10n.tr.errInvalidInput} \n");
}

class InternalSeverException extends AppException {
  InternalSeverException([String? message])
    : super(message, L10n.tr.errInternalServer);
}

class ErrorException {}

class ApiException extends AppException {
  ApiException([String? message]) : super(message, "");
}



