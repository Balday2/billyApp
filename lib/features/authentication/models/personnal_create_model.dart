

class PersonnalCreateModel {
  String nom;
  String prenom;
  String telephonePersonne;
  String dateNaissance;
  String lieuNaissance;
  String emailPersonne;
  String nationalite;
  String sexe;
  PersonnalCreateModel({
    required this.nom,
    required this.prenom,
    required this.telephonePersonne,
    required this.dateNaissance,
    required this.lieuNaissance,
    required this.emailPersonne,
    required this.nationalite,
    required this.sexe,
  });

    // empty 
  static PersonnalCreateModel empty() => PersonnalCreateModel(
    nom: '',
    prenom: '',
    telephonePersonne: '',
    dateNaissance: '',
    lieuNaissance: '',
    emailPersonne: '',
    nationalite: '',
    sexe: '',
  );

  PersonnalCreateModel copyWith({
    String? nom,
    String? prenom,
    String? telephonePersonne,
    String? dateNaissance,
    String? lieuNaissance,
    String? emailPersonne,
    String? nationalite,
    String? sexe,
  }) {
    return PersonnalCreateModel(
      nom: nom ?? this.nom,
      prenom: prenom ?? this.prenom,
      telephonePersonne: telephonePersonne ?? this.telephonePersonne,
      dateNaissance: dateNaissance ?? this.dateNaissance,
      lieuNaissance: lieuNaissance ?? this.lieuNaissance,
      emailPersonne: emailPersonne ?? this.emailPersonne,
      nationalite: nationalite ?? this.nationalite,
      sexe: sexe ?? this.sexe,
    );
  }

  // tojson 
  Map<String, dynamic> toJson() {
    return {
      "nom_personne": nom,
      "prenom": prenom,
      "telephone_personne": telephonePersonne,
      "date_naissance": dateNaissance,
      "lieu_naissance": lieuNaissance,
      "email_personne": emailPersonne,
      "nationalite": nationalite,
      "sexe": sexe,
    };
  }

}