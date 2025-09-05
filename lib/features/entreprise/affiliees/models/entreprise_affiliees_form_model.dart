
import 'package:billy/features/entreprise/affiliees/models/entreprise_affiliees_model.dart';

class EntrepriseAffilieesFormModel extends EntrepriseAffilieesModel {

  EntrepriseAffilieesFormModel({
    required String super.nom,
    required String super.adresse,
    required String super.telephone,
    required String super.email,
    super.id
  });

  // tojson 
  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['nom'] = nom;
    data['adresse'] = adresse;
    data['telephone'] = telephone;
    data['email'] = email;
    if(id != null) {
      data['id'] = id;
    }
    return data;
  }
}