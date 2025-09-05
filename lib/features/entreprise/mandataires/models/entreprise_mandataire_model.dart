import 'dart:convert';

class EntrepriseMandataireModel {
  int? id;
  String? nom;
  String? type;
  String? telephone;
  String? email;

  EntrepriseMandataireModel({this.id, this.nom, this.type, this.telephone, this.email});

  EntrepriseMandataireModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    nom = json['nom'];
    type = json['type'];
    telephone = json['telephone'];
    email = json['email'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['nom'] = nom;
    data['type'] = type;
    data['telephone'] = telephone;
    data['email'] = email;
    return data;
  }

  static EntrepriseMandataireModel mandataireFromJson(String str) => EntrepriseMandataireModel.fromJson(jsonDecode(str));
  static List<EntrepriseMandataireModel> mandataireListFromJson(String str) {
    final List result = jsonDecode(str);
    return result.map(((e) => EntrepriseMandataireModel.fromJson(e))).toList();
  } 
}
