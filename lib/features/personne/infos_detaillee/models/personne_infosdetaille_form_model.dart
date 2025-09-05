
import 'package:billy/features/personne/infos_detaillee/models/personne_infosdetaille_model.dart';

class PersonneInfosDetailleFormModel extends PersonneInfosDetailleModel {

  PersonneInfosDetailleFormModel({
    required String super.nom,
    required String super.prenom,
    required String super.telephone,
    required String super.email,
    required String super.reference,
  });

  // tojson 
  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['nom'] = nom;
    data['prenom'] = prenom;
    data['telephone'] = telephone;
    data['email'] = email;
    data['reference'] = reference;
    return data;
  }
}