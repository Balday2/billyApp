
import 'package:billy/features/personne/infossupplem/models/personne_infossupplem_model.dart';

class PersonneInfosSupplemFormModel extends PersonneInfosSupplemModel {

  PersonneInfosSupplemFormModel({
    required String super.genre,
    required String super.nationalite,
    required String super.dateNaissance,
    required String super.lieuNaissance,
    required String super.situationMatrimoniale,
    required String super.typePieceIdentite,
  });

  // tojson 
  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['genre'] = genre;
    data['nationalite'] = nationalite;
    data['date_naissance'] = dateNaissance;
    data['lieu_naissance'] = lieuNaissance;
    data['situation_matrimoniale'] = situationMatrimoniale;
    data['type_piece_identite'] = typePieceIdentite;
    return data;
  }
}