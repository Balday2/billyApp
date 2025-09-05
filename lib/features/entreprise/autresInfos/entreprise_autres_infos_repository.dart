

import 'dart:convert';

import 'package:billy/features/entreprise/autresInfos/models/entreprise_autres_infos_form_model.dart';
import 'package:billy/providers/api.provider.dart';
import 'package:billy/providers/api.request.dart';

class EntrepriseAutresInfosRepository {

  static Future<dynamic> get() async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.get,
        endpoint: "entreprises/autres-informations",
      )
    );
  }

  static Future<dynamic> update(EntrepriseAutresInfosFormModel data) async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.put,
        endpoint: "entreprises/autres-informations",
        body: jsonEncode(data.toJson())
      )
    );
  }
}