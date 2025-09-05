

import 'dart:convert';

import 'package:billy/features/entreprise/infossupplem/models/entreprise_infossupplem_form_model.dart';
import 'package:billy/providers/api.provider.dart';
import 'package:billy/providers/api.request.dart';

class EntrepriseInfosSupplemRepository {

  static Future<dynamic> get() async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.get,
        endpoint: "entreprises/informations-supplementaire",
      )
    );
  }

  static Future<dynamic> update(EntrepriseInfosSupplemFormModel data) async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.put,
        endpoint: "entreprises/informations-supplementaire",
        body: jsonEncode(data.toJson())
      )
    );
  }
}