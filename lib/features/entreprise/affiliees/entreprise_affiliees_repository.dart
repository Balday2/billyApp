

import 'dart:convert';

import 'package:billy/features/entreprise/affiliees/models/entreprise_affiliees_form_model.dart';
import 'package:billy/providers/api.provider.dart';
import 'package:billy/providers/api.request.dart';

class EntrepriseAffilieesRepository {

  static Future<dynamic> get() async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.get,
        endpoint: "entreprises-affillie/list-affiliation",
      )
    );
  }

  static Future<dynamic> add(EntrepriseAffilieesFormModel data) async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.post,
        endpoint: "entreprises-affillie/add-affiliation",
        body: jsonEncode(data.toJson())
      )
    );
  }



  static Future<dynamic> update(EntrepriseAffilieesFormModel data) async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.put,
        endpoint: "entreprises-affillie/${data.id}/update-affiliation",
        body: jsonEncode(data.toJson())
      )
    );
  }

  // delete affiliees 
  static Future<dynamic> delete(int id) async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.delete,
        endpoint: "entreprises-affillie/$id/delete",
      )
    );
  }
}