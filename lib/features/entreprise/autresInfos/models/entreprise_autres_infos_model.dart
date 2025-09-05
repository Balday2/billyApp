import 'dart:convert';

class EntrepriseAutresInfosModel {
  String? pays;
  int? geranExpose;
  String? souceActivite;
  String? revenuAnnuelMoyen;
  String? autreSource;

  EntrepriseAutresInfosModel({this.pays, this.geranExpose, this.souceActivite, this.revenuAnnuelMoyen, this.autreSource});

  EntrepriseAutresInfosModel.fromJson(Map<String, dynamic> json) {
    pays = json['pays'];
    geranExpose = json['geran_expose'];
    souceActivite = json['souce_activite'];
    revenuAnnuelMoyen = json['revenu_annuel_moyen'];
    autreSource = json['autre_source'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['pays'] = pays;
    data['geranExpose'] = geranExpose;
    data['souce_activite'] = souceActivite;
    data['revenu_annuel_moyen'] = revenuAnnuelMoyen;
    data['autre_source'] = autreSource;
    return data;
  }

  static EntrepriseAutresInfosModel autresInfosFromJson(String str) => EntrepriseAutresInfosModel.fromJson(jsonDecode(str));
  static List<EntrepriseAutresInfosModel> autresInfosListFromJson(String str) {
    final List result = jsonDecode(str);
    return result.map(((e) => EntrepriseAutresInfosModel.fromJson(e))).toList();
  } 
}
