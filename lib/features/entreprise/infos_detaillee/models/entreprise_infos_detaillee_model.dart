import 'dart:convert';

class EntrepriseInfosDetailleeModel {
  int? id;
  String? reference;
  String? nom;
  String? adresse;
  String? rccm;

  EntrepriseInfosDetailleeModel({
    this.id,
    this.reference,
    this.nom,
    this.adresse,
    this.rccm,
  });

  EntrepriseInfosDetailleeModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    reference = json['reference'];
    nom = json['nom'];
    adresse = json['adresse'];
    rccm = json['rccm'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['reference'] = reference;
    data['nom'] = nom;
    data['adresse'] = adresse;
    data['rccm'] = rccm;
    return data;
  }

  static EntrepriseInfosDetailleeModel infosDetailleeFromJson(String str) => EntrepriseInfosDetailleeModel.fromJson(jsonDecode(str));
}
