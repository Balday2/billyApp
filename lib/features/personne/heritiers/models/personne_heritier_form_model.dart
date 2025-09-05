
import 'package:billy/features/personne/heritiers/models/personne_heritier_model.dart';

class PersonneHeritierFormModel extends PersonneHeritierModel {

  PersonneHeritierFormModel({
    required String super.nom,
    required String super.prenom,
    required String super.telephone,
    required String super.natureRelation,
    super.id
  });

  // tojson 
  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['nom'] = nom;
    data['prenom'] = prenom;
    data['telephone'] = telephone;
    data['nature_relation'] = natureRelation;
    if(id != null) {
      data['id'] = id;
    }
    return data;
  }
}