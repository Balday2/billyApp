

import 'dart:convert';

import 'package:billy/features/personne/heritiers/models/personne_heritier_form_model.dart';
import 'package:billy/providers/api.provider.dart';
import 'package:billy/providers/api.request.dart';

class PersonneHeritierRepository {

  static Future<dynamic> get() async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.get,
        endpoint: "personnes/liste-heritier",
      )
    );
  }

  static Future<dynamic> add(PersonneHeritierFormModel data) async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.post,
        endpoint: "personnes/add-heritier",
        body: jsonEncode(data.toJson())
      )
    );
  }



  static Future<dynamic> update(PersonneHeritierFormModel data) async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.put,
        endpoint: "personnes/${data.id}/update-heritier",
        body: jsonEncode(data.toJson())
      )
    );
  }

  // delete heritier 
  static Future<dynamic> delete(int id) async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.delete,
        endpoint: "personnes/$id/heritier/delete",
      )
    );
  }
}