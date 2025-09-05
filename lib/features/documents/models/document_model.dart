import 'dart:convert';

class DocumentModel {
  int? id;
  String? reference;
  String? description;
  String? lien;

  DocumentModel(
      {this.id, this.reference, this.description, this.lien});

  DocumentModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    reference = json['reference'];
    description = json['description'];
    lien = json['lien'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['reference'] = reference;
    data['description'] = description;
    data['lien'] = lien;
    return data;
  }

  static DocumentModel documentFromJson(String str) => DocumentModel.fromJson(jsonDecode(str));
  static List<DocumentModel> documentListFromJson(String str) {
    final List result = jsonDecode(str);
    return result.map(((e) => DocumentModel.fromJson(e))).toList();
  } 
}
