
import 'package:billy/features/documents/models/document_model.dart';

class DocumentFormModel extends DocumentModel {

 DocumentFormModel({
    required String super.reference,
    required String super.lien,
    required String super.description,
    super.id
  });


  // tojson 
  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['reference'] = reference;
    data['description'] = description;
    data['lien'] = lien;
    if(id != null) {
      data['id'] = id;
    }
    return data;
  }
}