
import 'package:movie_app/utils/enums.dart';

class MovieApiResponse<T> {
Status? status;
String? message;
List<T>? data;

MovieApiResponse(this.status,this.data,this.message);

MovieApiResponse.loading(): status = Status.loading;
MovieApiResponse.completed(this.data): status = Status.completed;
MovieApiResponse.error(this.message) : status = Status.error;

@override
  String toString() {
    // TODO: implement toString
    return "Status: $status Message: $message Data: $data";
  }
}