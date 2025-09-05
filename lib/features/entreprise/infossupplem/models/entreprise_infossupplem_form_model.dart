
import 'package:billy/features/entreprise/infossupplem/models/entreprise_infossupplem_model.dart';

class EntrepriseInfosSupplemFormModel extends EntrepriseInfosSupplemModel {

  EntrepriseInfosSupplemFormModel({
    required String super.telephone,
    required String super.email,
    required String super.taille,
    required String super.bp,
  });

  // tojson 
  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['telephone'] = telephone;
    data['email'] = email;
    data['type'] = taille;
    data['bp'] = bp;
    return data;
  }
}