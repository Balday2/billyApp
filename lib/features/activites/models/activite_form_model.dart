
import 'package:billy/features/activites/models/activite_model.dart';

class ActiviteFormModel extends ActiviteModel {

  ActiviteFormModel({
    required String super.reference,
    required String super.type,
    required String super.description,
    super.id
  });

  // tojson 
  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['reference'] = reference;
    data['type'] = type;
    data['description'] = description;
    if(id != null) {
      data['id'] = id;
    }
    return data;
  }
}