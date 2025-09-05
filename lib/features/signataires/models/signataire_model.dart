import 'dart:convert';

class SignataireModel {
  int? id;
  String? nom;
  String? telephone;
  String? email;
  String? type;
  String? photo;

  SignataireModel(
      {this.id, this.nom, this.telephone, this.email, this.type, this.photo});

  SignataireModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    nom = json['nom'];
    telephone = json['telephone'];
    email = json['email'];
    type = json['type'];
    photo = json['photo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['nom'] = nom;
    data['telephone'] = telephone;
    data['email'] = email;
    data['type'] = type;
    data['photo'] = photo;
    return data;
  }

  static SignataireModel signataireFromJson(String str) => SignataireModel.fromJson(jsonDecode(str));
  static List<SignataireModel> signataireListFromJson(String str) {
    final List result = jsonDecode(str);
    return result.map(((e) => SignataireModel.fromJson(e))).toList();
  } 
}
