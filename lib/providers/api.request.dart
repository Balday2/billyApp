import 'package:billy/utils/constants/constants.dart';

enum HTTPMethod { get, post, delete, put, patch }

extension HTTPMethodWord on HTTPMethod {
  String get word {
    switch (this) {
      case HTTPMethod.get:
        return "get";
      case HTTPMethod.post:
        return "post";
      case HTTPMethod.put:
        return "put";
      case HTTPMethod.patch:
        return "patch";
      case HTTPMethod.delete:
        return "delete";
    }
  }
}


class APIRequest {
  String url;
  HTTPMethod  method;
  dynamic body;
  String? path;
  String? endpoint;
  String? params;
  List<String>? files;
  String?  fileField;
  int?  timeout;
  Map<String, String>?  headers;
  Map<String, String>?  query;

  APIRequest({
      this.url = '${XConstants.uri}api/',
      required this.method,
      this.path,
      this.fileField,
      this.body,
      this.endpoint,
      this.params,
      this.files,
      this.headers,
      this.query,
      this.timeout = 30,
    });

}