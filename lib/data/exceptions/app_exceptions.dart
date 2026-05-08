

class AppExceptions implements Exception {
  final _message;
  final _prefix;
  const AppExceptions([this._message,this._prefix]);

  @override
  String toString() {
    // TODO: implement toString
    return "$_message,$_prefix";
  }
}

class NoInternetException extends AppExceptions {
  NoInternetException([String? message]):super(message,'No Internet Connection');
}

class RequestTimeOutException extends AppExceptions{
  RequestTimeOutException([String? message]):super(message,"Request Time out");
}
class BadRequestException extends AppExceptions {
  BadRequestException([String? message]):super(message,"Bad Request");
}

class UnauthorizedException extends AppExceptions{
  UnauthorizedException([String? message]):super(message,'Unauthorized Request');
}
class InvalidInputException extends AppExceptions{
  InvalidInputException([String? message]):super(message,'Unauthorized Request');
}