
import 'package:billy/features/personne/contacts/models/personne_contact_model.dart';

class PersonneContactFormModel extends PersonneContactModel {

  PersonneContactFormModel({
    required String super.nom,
    required String super.adresse,
    required String super.telephone,
    required String super.email,
    required String super.relation,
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
    data['relation'] = relation;
    if(id != null) {
      data['id'] = id;
    }
    return data;
  }
}