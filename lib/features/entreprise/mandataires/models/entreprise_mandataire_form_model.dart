
import 'package:billy/features/entreprise/mandataires/models/entreprise_mandataire_model.dart';

class EntrepriseMandataireFormModel extends EntrepriseMandataireModel {

  EntrepriseMandataireFormModel({
    required String super.nom,
    required String super.type,
    required String super.telephone,
    required String super.email,
    super.id
  });

  // tojson 
  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['nom'] = nom;
    data['type'] = type;
    data['telephone'] = telephone;
    data['email'] = email;
    if(id != null) {
      data['id'] = id;
    }
    return data;
  }
}