import 'dart:convert';

class ActiviteModel {
  int? id;
  String? reference;
  String? type;
  String? description;

  ActiviteModel({this.id, this.reference, this.type, this.description});

  ActiviteModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    reference = json['reference'];
    type = json['type'];
    description = json['description'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['reference'] = reference;
    data['type'] = type;
    data['description'] = description;
    return data;
  }

  static ActiviteModel activiteFromJson(String str) => ActiviteModel.fromJson(jsonDecode(str));
  static List<ActiviteModel> activiteListFromJson(String str) {
    final List result = jsonDecode(str);
    return result.map(((e) => ActiviteModel.fromJson(e))).toList();
  } 
}
