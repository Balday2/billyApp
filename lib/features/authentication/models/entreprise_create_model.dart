

class EntrepriseCreateModel {
  String nom;
  String rccm;
  String telephoneEntreprise;
  String emailEntreprise;
  String adresse;
  String nif;
  EntrepriseCreateModel({
    required this.nom,
    required this.rccm,
    required this.telephoneEntreprise,
    required this.emailEntreprise,
    required this.adresse,
    required this.nif,
  });

    // empty 
  static EntrepriseCreateModel empty() => EntrepriseCreateModel(
    nom: '',
    rccm: '',
    telephoneEntreprise: '',
    emailEntreprise: '',
    adresse: '',
    nif: '',
  );

  EntrepriseCreateModel copyWith({
    String? nom,
    String? rccm,
    String? telephoneEntreprise,
    String? dateNaissance,
    String? lieuNaissance,
    String? emailEntreprise,
    String? adresse,
    String? nif,
  }) {
    return EntrepriseCreateModel(
      nom: nom ?? this.nom,
      rccm: rccm ?? this.rccm,
      telephoneEntreprise: telephoneEntreprise ?? this.telephoneEntreprise,
      emailEntreprise: emailEntreprise ?? this.emailEntreprise,
      adresse: adresse ?? this.adresse,
      nif: nif ?? this.nif,
    );
  }

  // tojson 
  Map<String, dynamic> toJson() {
    return {
      "nom_entreprise": nom,
      "rccm": rccm,
      "telephone_entreprise": telephoneEntreprise,
      "email_entreprise": emailEntreprise,
      "adresse": adresse,
      "nif": nif,
    };
  }

}