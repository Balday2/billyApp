import 'dart:convert';

class PlacementsInvestisseurDetailsModel {
  Infos? infos;
  InvestisseurPlacement? placement;
  List<InvestisseurTransactions>? transactions;

  PlacementsInvestisseurDetailsModel(
      {this.infos, this.placement, this.transactions});

  PlacementsInvestisseurDetailsModel.fromJson(Map<String, dynamic> json) {
    infos = json['infos'] != null ? Infos.fromJson(json['infos']) : null;
    placement = json['placement'] != null
        ? InvestisseurPlacement.fromJson(json['placement'])
        : null;
    if (json['transactions'] != null) {
      transactions = <InvestisseurTransactions>[];
      json['transactions'].forEach((v) {
        transactions!.add(InvestisseurTransactions.fromJson(v));
      });
    }
  }

  static PlacementsInvestisseurDetailsModel detailsFromJson(String str) => PlacementsInvestisseurDetailsModel.fromJson(jsonDecode(str));
}

class Infos {
  String? uuid;
  String? reference;
  String? secteur;
  String? amortissement;
  String? recouvrement;
  String? garantie;
  String? status;

  Infos(
      {this.uuid,
      this.reference,
      this.secteur,
      this.amortissement,
      this.recouvrement,
      this.garantie,
      this.status});

  Infos.fromJson(Map<String, dynamic> json) {
    uuid = json['uuid'];
    reference = json['reference'];
    secteur = json['secteur'];
    amortissement = json['amortissement'];
    recouvrement = json['recouvrement'];
    garantie = json['garantie'];
    status = json['status'];
  }
}

class InvestisseurPlacement {
  String? montant;
  String? interet;
  String? comissionAgence;
  String? comissionAgenceMontant;
  String? montantRetour;
  String? montantNet;
  String? amortissement;
  String? delaiRecouvrement;

  InvestisseurPlacement(
      {this.montant,
      this.interet,
      this.comissionAgence,
      this.comissionAgenceMontant,
      this.montantRetour,
      this.montantNet,
      this.amortissement,
      this.delaiRecouvrement});

  InvestisseurPlacement.fromJson(Map<String, dynamic> json) {
    montant = json['montant'];
    interet = json['interet'];
    comissionAgence = json['comission_agence'];
    comissionAgenceMontant = json['comission_agence_montant'];
    montantRetour = json['montant_retour'];
    montantNet = json['montant_net'];
    amortissement = json['amortissement'];
    delaiRecouvrement = json['delai_recouvrement'];
  }
}

class InvestisseurTransactions {
  String? date;
  String? reference;
  String? type;
  String? montant;
  String? montantLettre;
  String? description;
  String? status;

  InvestisseurTransactions(
      {this.date,
      this.reference,
      this.type,
      this.montant,
      this.montantLettre,
      this.description,
      this.status});

  InvestisseurTransactions.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    reference = json['reference'];
    type = json['type'];
    montant = json['montant'];
    montantLettre = json['montant_lettre'];
    description = json['description'];
    status = json['status'];
  }
}
