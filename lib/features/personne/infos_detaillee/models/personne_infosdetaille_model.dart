import 'dart:convert';

class PersonneInfosDetailleModel {
  String? nom;
  String? prenom;
  String? telephone;
  String? reference;
  String? email;

  PersonneInfosDetailleModel({this.nom, this.prenom, this.telephone, this.reference, this.email});

  PersonneInfosDetailleModel.fromJson(Map<String, dynamic> json) {
    nom = json['nom'];
    prenom = json['prenom'];
    telephone = json['telephone'];
    reference = json['reference'];
    email = json['email'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['nom'] = nom;
    data['prenom'] = prenom;
    data['telephone'] = telephone;
    data['reference'] = reference;
    data['email'] = email;
    return data;
  }

  static PersonneInfosDetailleModel infosDetailleFromJson(String str) => PersonneInfosDetailleModel.fromJson(jsonDecode(str));
  static List<PersonneInfosDetailleModel> infosDetailleListFromJson(String str) {
    final List result = jsonDecode(str);
    return result.map(((e) => PersonneInfosDetailleModel.fromJson(e))).toList();
  } 
}
