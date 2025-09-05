

import 'dart:convert';

import 'package:billy/features/entreprise/mandataires/models/entreprise_mandataire_form_model.dart';
import 'package:billy/providers/api.provider.dart';
import 'package:billy/providers/api.request.dart';

class EntrepriseMandataireRepository {

  static Future<dynamic> get() async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.get,
        endpoint: "mendataires/liste-mendataires",
      )
    );
  }

  static Future<dynamic> add(EntrepriseMandataireFormModel data) async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.post,
        endpoint: "mendataires/add-mendataires",
        body: jsonEncode(data.toJson())
      )
    );
  }



  static Future<dynamic> update(EntrepriseMandataireFormModel data) async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.put,
        endpoint: "mendataires/${data.id}/update-mendataires",
        body: jsonEncode(data.toJson())
      )
    );
  }

  // delete mandataire 
  static Future<dynamic> delete(int id) async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.delete,
        endpoint: "mendataires/$id/delete",
      )
    );
  }
}