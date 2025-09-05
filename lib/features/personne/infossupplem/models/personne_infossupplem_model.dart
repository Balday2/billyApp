import 'dart:convert';

class PersonneInfosSupplemModel {
  String? genre;
  String? nationalite;
  String? dateNaissance;
  String? lieuNaissance;
  String? situationMatrimoniale;
  String? typePieceIdentite;

  PersonneInfosSupplemModel({this.genre, this.nationalite, this.dateNaissance, this.lieuNaissance, this.situationMatrimoniale, this.typePieceIdentite});

  PersonneInfosSupplemModel.fromJson(Map<String, dynamic> json) {
    genre = json['genre'];
    nationalite = json['nationalite'];
    dateNaissance = json['date_naissance'];
    lieuNaissance = json['lieu_naissance'];
    situationMatrimoniale = json['situation_matrimoniale'];
    typePieceIdentite = json['type_piece_identite'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['genre'] = genre;
    data['nationalite'] = nationalite;
    data['date_naissance'] = dateNaissance;
    data['lieu_naissance'] = lieuNaissance;
    data['situation_matrimoniale'] = situationMatrimoniale;
    data['type_piece_identite'] = typePieceIdentite;
    return data;
  }

  static PersonneInfosSupplemModel infosSupplemFromJson(String str) => PersonneInfosSupplemModel.fromJson(jsonDecode(str));
  static List<PersonneInfosSupplemModel> infosSupplemListFromJson(String str) {
    final List result = jsonDecode(str);
    return result.map(((e) => PersonneInfosSupplemModel.fromJson(e))).toList();
  } 
}
