import 'dart:convert';

class EntrepriseAffilieesModel {
  int? id;
  String? nom;
  String? adresse;
  String? telephone;
  String? email;

  EntrepriseAffilieesModel({this.id, this.nom, this.adresse, this.telephone, this.email});

  EntrepriseAffilieesModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    nom = json['nom'];
    adresse = json['adresse'];
    telephone = json['telephone'];
    email = json['email'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['nom'] = nom;
    data['adresse'] = adresse;
    data['telephone'] = telephone;
    data['email'] = email;
    return data;
  }

  static EntrepriseAffilieesModel affilieesFromJson(String str) => EntrepriseAffilieesModel.fromJson(jsonDecode(str));
  static List<EntrepriseAffilieesModel> affilieesListFromJson(String str) {
    final List result = jsonDecode(str);
    return result.map(((e) => EntrepriseAffilieesModel.fromJson(e))).toList();
  } 
}
