

import 'dart:convert';

import 'package:billy/features/personne/infos_detaillee/models/personne_infosdetaille_form_model.dart';
import 'package:billy/providers/api.provider.dart';
import 'package:billy/providers/api.request.dart';

class PersonneInfosDetailleRepository {

  static Future<dynamic> get() async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.get,
        endpoint: "personnes/informations-detaillee",
      )
    );
  }

  static Future<dynamic> update(PersonneInfosDetailleFormModel data) async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.put,
        endpoint: "personnes/update-infos-detaillee",
        body: jsonEncode(data.toJson())
      )
    );
  }
}