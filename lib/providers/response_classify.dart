import 'package:billy/enums/response_enum.dart';

class ResponseClassify<T> {
  ResponseEnum status;
  T? data;
  String? error;

  ResponseClassify.loading() : status = ResponseEnum.loading;

  ResponseClassify.completed(this.data) : status = ResponseEnum.completed;

  ResponseClassify.error(this.error) : status = ResponseEnum.error;

  @override
  String toString() {
    return "Status : $status \n Message :  \n Data : $data Error : $error";
  }
}