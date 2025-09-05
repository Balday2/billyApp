

import 'dart:convert';

import 'package:billy/features/signataires/models/signataire_form_model.dart';
import 'package:billy/providers/api.provider.dart';
import 'package:billy/providers/api.request.dart';

class SignataireRepository {

  static Future<dynamic> get() async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.get,
        endpoint: "signataires/list-signataires",
      )
    );
  }

  static Future<dynamic> add(SignataireFormModel data) async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.post,
        endpoint: "signataires/add-signataires",
        body: jsonEncode(data.toJson()),
      )
    );
  }



  static Future<dynamic> update(SignataireFormModel data) async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.put,
        endpoint: "signataires/${data.id}/update-signataires",
        body: jsonEncode(data.toJson())
      )
    );
  }

  // delete 
  static Future<dynamic> delete(int id) async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.delete,
        endpoint: "signataires/$id/delete",
      )
    );
  }
}