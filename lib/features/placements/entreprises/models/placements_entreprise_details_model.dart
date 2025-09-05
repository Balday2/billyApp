import 'dart:convert';

class PlacementsEntrepriseDetailsModel {
  Infos? infos;
  EntreprisePlacement? placement;
  List<EntreprisePlacementTransactions>? transactions;

  PlacementsEntrepriseDetailsModel(
      {this.infos, this.placement, this.transactions});

  PlacementsEntrepriseDetailsModel.fromJson(Map<String, dynamic> json) {
    infos = json['infos'] != null ? Infos.fromJson(json['infos']) : null;
    placement = json['placement'] != null
        ? EntreprisePlacement.fromJson(json['placement'])
        : null;
    if (json['transactions'] != null) {
      transactions = <EntreprisePlacementTransactions>[];
      json['transactions'].forEach((v) {
        transactions!.add(EntreprisePlacementTransactions.fromJson(v));
      });
    }
  }

  static PlacementsEntrepriseDetailsModel detailsFromJson(String str) => PlacementsEntrepriseDetailsModel.fromJson(jsonDecode(str));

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

class EntreprisePlacement {
  String? pourcentageInvestisseur;
  String? comissionAgence;
  String? comissionAgenceMontant;
  String? montantPercu;
  String? montantNet;
  String? solde;

  EntreprisePlacement(
      {this.pourcentageInvestisseur,
      this.comissionAgence,
      this.comissionAgenceMontant,
      this.montantPercu,
      this.montantNet,
      this.solde});

  EntreprisePlacement.fromJson(Map<String, dynamic> json) {
    pourcentageInvestisseur = json['pourcentage_investisseur'];
    comissionAgence = json['comission_agence'];
    comissionAgenceMontant = json['comission_agence_montant'];
    montantPercu = json['montant_percu'];
    montantNet = json['montant_net'];
    solde = json['solde'];
  }
}

class EntreprisePlacementTransactions {
  String? date;
  String? reference;
  String? type;
  String? montant;
  String? montantLettre;
  String? description;
  String? status;

  EntreprisePlacementTransactions(
      {this.date,
      this.reference,
      this.type,
      this.montant,
      this.montantLettre,
      this.description,
      this.status});

  EntreprisePlacementTransactions.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    reference = json['reference'];
    type = json['type'];
    montant = json['montant'];
    montantLettre = json['montant_lettre'];
    description = json['description'];
    status = json['status'];
  }
}
