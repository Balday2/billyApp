import 'dart:convert';

class PersonneHeritierModel {
  int? id;
  String? nom;
  String? prenom;
  String? telephone;
  String? natureRelation;

  PersonneHeritierModel({this.id, this.nom, this.prenom, this.telephone, this.natureRelation});

  PersonneHeritierModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    nom = json['nom'];
    prenom = json['prenom'];
    telephone = json['telephone'];
    natureRelation = json['nature_relation'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['nom'] = nom;
    data['prenom'] = prenom;
    data['telephone'] = telephone;
    data['nature_relation'] = natureRelation;
    return data;
  }

  static PersonneHeritierModel heritierFromJson(String str) => PersonneHeritierModel.fromJson(jsonDecode(str));
  static List<PersonneHeritierModel> heritierListFromJson(String str) {
    final List result = jsonDecode(str);
    return result.map(((e) => PersonneHeritierModel.fromJson(e))).toList();
  } 
}
