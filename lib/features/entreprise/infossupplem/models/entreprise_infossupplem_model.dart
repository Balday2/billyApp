import 'dart:convert';

class EntrepriseInfosSupplemModel {
  String? telephone;
  String? email;
  String? taille;
  String? bp;

  EntrepriseInfosSupplemModel({this.telephone, this.email, this.taille, this.bp});

  EntrepriseInfosSupplemModel.fromJson(Map<String, dynamic> json) {
    telephone = json['telephone'];
    email = json['email'];
    taille = json['taille'];
    bp = json['bp'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['telephone'] = telephone;
    data['email'] = email;
    data['taille'] = taille;
    data['bp'] = bp;
    return data;
  }

  static EntrepriseInfosSupplemModel infosSupplemFromJson(String str) => EntrepriseInfosSupplemModel.fromJson(jsonDecode(str));
  static List<EntrepriseInfosSupplemModel> infosSupplemListFromJson(String str) {
    final List result = jsonDecode(str);
    return result.map(((e) => EntrepriseInfosSupplemModel.fromJson(e))).toList();
  } 
}
