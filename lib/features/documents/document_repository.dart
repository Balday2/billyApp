

import 'dart:convert';

import 'package:billy/features/documents/models/document_form_model.dart';
import 'package:billy/providers/api.provider.dart';
import 'package:billy/providers/api.request.dart';

class DocumentRepository {

  static Future<dynamic> get() async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.get,
        endpoint: "documents/list-documents",
      )
    );
  }

  static Future<dynamic> add(DocumentFormModel data) async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.post,
        endpoint: "documents/add-documents",
        body: jsonEncode(data.toJson()),
      )
    );
  }


  static Future<dynamic> uploadFile(String file) async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.post,
        endpoint: "documents/upload",
        body: {},
        files: [file],
        fileField: 'file'
      )
    );
  }



  static Future<dynamic> update(DocumentFormModel data) async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.put,
        endpoint: "documents/${data.id}/update-documents",
        body: jsonEncode(data.toJson())
      )
    );
  }

  // delete 
  static Future<dynamic> delete(int id) async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.delete,
        endpoint: "documents/$id/documents/delete",
      )
    );
  }
}