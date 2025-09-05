import 'dart:convert';

class PersonneContactModel {
  int? id;
  String? nom;
  String? adresse;
  String? telephone;
  String? relation;
  String? email;

  PersonneContactModel({this.id, this.nom, this.adresse, this.telephone, this.relation, this.email});

  PersonneContactModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    nom = json['nom'];
    adresse = json['adresse'];
    telephone = json['telephone'];
    relation = json['relation'];
    email = json['email'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['nom'] = nom;
    data['adresse'] = adresse;
    data['telephone'] = telephone;
    data['relation'] = relation;
    data['email'] = email;
    return data;
  }

  static PersonneContactModel contactFromJson(String str) => PersonneContactModel.fromJson(jsonDecode(str));
  static List<PersonneContactModel> contactListFromJson(String str) {
    final List result = jsonDecode(str);
    return result.map(((e) => PersonneContactModel.fromJson(e))).toList();
  } 
}
