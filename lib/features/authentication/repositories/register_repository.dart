

import 'dart:convert';

import 'package:billy/models/token_model.dart';
import 'package:billy/providers/api.provider.dart';
import 'package:billy/providers/api.request.dart';
import 'package:billy/providers/api.uploadfile.dart';

class RegisterRepository {

  static Future<dynamic> register(var data) async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.post,
        endpoint: "register",
        body: jsonEncode(data)
      )
    );
  }

  static Future<List> uploadFile(String file) async {
    final token = TokenModel.getToken().token;
    return await UploadFile(
      file: file,
      token: token!,
      endPoint: 'uploadFile',
      field: 'file',
    ).uploadFile();
  }

}