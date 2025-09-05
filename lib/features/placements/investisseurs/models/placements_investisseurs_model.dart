import 'dart:convert';


class PlacementsInvestisseurModel {
  String? uuid;
  String? amortissement;
  String? reference;
  String? recouvrement;
  String? garantie;
  String? secteur;
  String? status;

  PlacementsInvestisseurModel({
    this.uuid, 
    this.amortissement, 
    this.reference, 
    this.recouvrement, 
    this.garantie,
    this.secteur,
    this.status,
  });

  PlacementsInvestisseurModel.fromJson(Map<String, dynamic> json) {
    uuid = json['uuid'];
    amortissement = json['amortissement'];
    reference = json['reference'];
    recouvrement = json['recouvrement'];
    garantie = json['garantie'];
    secteur = json['secteur'];
    status = json['status'];
  }

  static PlacementsInvestisseurModel investisseurFromJson(String str) => PlacementsInvestisseurModel.fromJson(jsonDecode(str));
  static List<PlacementsInvestisseurModel> investisseurListFromJson(String str) {
    final List result = jsonDecode(str);
    return result.map(((e) => PlacementsInvestisseurModel.fromJson(e))).toList();
  } 
}
