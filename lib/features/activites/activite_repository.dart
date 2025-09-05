

import 'dart:convert';

import 'package:billy/features/activites/models/activite_form_model.dart';
import 'package:billy/providers/api.provider.dart';
import 'package:billy/providers/api.request.dart';

class ActiviteRepository {

  static Future<dynamic> get() async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.get,
        endpoint: "activites/list-activites",
      )
    );
  }

  static Future<dynamic> add(ActiviteFormModel data) async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.post,
        endpoint: "activites/add-activites",
        body: jsonEncode(data.toJson())
      )
    );
  }



  static Future<dynamic> update(ActiviteFormModel data) async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.put,
        endpoint: "activites/${data.id}/update-activites",
        body: jsonEncode(data.toJson())
      )
    );
  }

  // delete activite 
  static Future<dynamic> delete(int id) async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.delete,
        endpoint: "activites/$id/delete",
      )
    );
  }
}