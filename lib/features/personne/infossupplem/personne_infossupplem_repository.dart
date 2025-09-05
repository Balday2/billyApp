

import 'dart:convert';

import 'package:billy/features/personne/infossupplem/models/personne_infossupplem_form_model.dart';
import 'package:billy/providers/api.provider.dart';
import 'package:billy/providers/api.request.dart';

class PersonneInfosSupplemRepository {

  static Future<dynamic> get() async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.get,
        endpoint: "personnes/informations-supplementaires",
      )
    );
  }

  static Future<dynamic> update(PersonneInfosSupplemFormModel data) async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.put,
        endpoint: "personnes/update-infos-supplementaires",
        body: jsonEncode(data.toJson())
      )
    );
  }
}