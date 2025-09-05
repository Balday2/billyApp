import 'dart:convert';

class PlacementsEntrepriseModel {
  String? uuid;
  String? reference;
  String? secteur;
  String? amortissement;
  String? recouvrement;
  String? garantie;
  String? status;

  PlacementsEntrepriseModel({
    this.uuid, 
    this.reference, 
    this.secteur, 
    this.amortissement,
    this.recouvrement,
    this.garantie,
    this.status
  });

  PlacementsEntrepriseModel.fromJson(Map<String, dynamic> json) {
    uuid = json['uuid'];
    reference = json['reference'];
    secteur = json['secteur'];
    amortissement = json['amortissement'];
    recouvrement = json['recouvrement'];
    garantie = json['garantie'];
    status = json['status'];
  }

  static List<PlacementsEntrepriseModel> placementsEntrepriseListFromJson(String str) {
    final List result = jsonDecode(str);
    return result.map(((e) => PlacementsEntrepriseModel.fromJson(e))).toList();
  } 
}



