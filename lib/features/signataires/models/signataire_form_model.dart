
import 'package:billy/features/signataires/models/signataire_model.dart';

class SignataireFormModel extends SignataireModel {

 SignataireFormModel({
    required String super.email,
    required String super.nom,
    required String super.telephone,
    required String super.photo,
    required String super.type,
    required this.description,
    super.id
  });

  final String description;

  // tojson 
  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['email'] = email;
    data['nom'] = nom;
    data['type'] = type;
    data['description'] = description;
    data['telephone'] = telephone;
    // data['photo'] = photo;
    if(id != null) {
      data['id'] = id;
    }
    return data;
  }
}