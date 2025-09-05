import 'dart:convert';

class WalletAccountModel {
  int? id;
  String? code;
  String? genre;
  String? type;
  String? nature;
  String? signature;
  String? categorie;

  WalletAccountModel({
    this.id,
    this.code,
    this.genre,
    this.type,
    this.nature,
    this.signature,
    this.categorie
  });

  WalletAccountModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    code = json['code'];
    genre = json['genre'];
    type = json['type'];
    nature = json['nature'];
    signature = json['signature'];
    categorie = json['categorie'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['code'] = code;
    data['genre'] = genre;
    data['type'] = type;
    data['nature'] = nature;
    data['signature'] = signature;
    data['categorie'] = categorie;
    return data;
  }

  static WalletAccountModel walletFromJson(String str) => WalletAccountModel.fromJson(jsonDecode(str));
}
