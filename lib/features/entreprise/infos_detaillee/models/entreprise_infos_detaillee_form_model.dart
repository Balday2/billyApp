
import 'package:billy/features/entreprise/infos_detaillee/models/entreprise_infos_detaillee_model.dart';

class EntrepriseInfosDetailleeFormModel extends EntrepriseInfosDetailleeModel {

  EntrepriseInfosDetailleeFormModel({
    required String super.reference,
    required String super.adresse,
    required String super.nom,
    required String super.rccm,
    super.id
  });

  // tojson 
  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['reference'] = reference;
    data['adresse'] = adresse;
    data['nom'] = nom;
    data['rccm'] = rccm;
    if(id != null) {
      data['id'] = id;
    }
    return data;
  }
}