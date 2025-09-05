

import 'dart:convert';

import 'package:billy/features/personne/contacts/models/personne_contact_form_model.dart';
import 'package:billy/providers/api.provider.dart';
import 'package:billy/providers/api.request.dart';

class PersonneContactRepository {

  static Future<dynamic> get() async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.get,
        endpoint: "personnes/liste-contact",
      )
    );
  }

  static Future<dynamic> add(PersonneContactFormModel data) async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.post,
        endpoint: "personnes/add-contact",
        body: jsonEncode(data.toJson())
      )
    );
  }



  static Future<dynamic> update(PersonneContactFormModel data) async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.put,
        endpoint: "personnes/${data.id}/update-contact",
        body: jsonEncode(data.toJson())
      )
    );
  }

  // delete contact 
  static Future<dynamic> delete(int id) async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.delete,
        endpoint: "personnes/$id/contact/delete",
      )
    );
  }
}