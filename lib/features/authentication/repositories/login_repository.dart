

import 'dart:convert';

import 'package:billy/providers/api.provider.dart';
import 'package:billy/providers/api.request.dart';

class LoginRepository {

  static Future<dynamic> login(var data) async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.post,
        endpoint: "auth/login",
        body: jsonEncode(data)
      )
    );
  }

  static Future<dynamic> verifyOtp(var data) async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.post,
        endpoint: "auth/login/verify",
        body: jsonEncode(data)
      )
    );
  }

  static Future<dynamic> forgotPassword(var data) async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.put,
        endpoint: "users/forgotPassword",
        body: jsonEncode(data),
      )
    );
  }

  static Future<dynamic> changePassword(var data) async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.put,
        endpoint: "users/changePassword",
        body: jsonEncode(data),
      )
    );
  }

}