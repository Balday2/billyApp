

import 'dart:convert';

import 'package:billy/features/entreprise/infos_detaillee/models/entreprise_infos_detaillee_form_model.dart';
import 'package:billy/providers/api.provider.dart';
import 'package:billy/providers/api.request.dart';

class EntrepriseInfosDetailleeRepository {

  static Future<dynamic> get() async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.get,
        endpoint: "entreprises/informations-detailles",
      )
    );
  }



  static Future<dynamic> update(EntrepriseInfosDetailleeFormModel data) async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.put,
        endpoint: "entreprises/informations-detailles",
        body: jsonEncode(data.toJson())
      )
    );
  }

}