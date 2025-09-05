
import 'package:get_storage/get_storage.dart';
import 'package:billy/utils/constants/constants.dart';

class TokenModel {
  String? token;
  String? genre;
  String? nom;
  String? code;
  String? numeroCompte;
  String? status;

  TokenModel({
    this.token,
    this.genre,
    this.nom,
    this.code,
    this.numeroCompte,
    this.status
  });

  Map<String, dynamic> toJson() {
    return {
      "token": token,
      "genre": genre,
      "nom": nom,
      "code": code,
      "numero_compte": numeroCompte,
      "status": status
    };
  }

  TokenModel.fromJson(Map<String, dynamic> json) {
    token = json['token'];
    genre = json['genre'];
    nom = json['nom'];
    code = json['code'];
    numeroCompte = json['numero_compte'];
    status = json['status'];
  }

  TokenModel.empty(): this(
    token: null,
    genre: null,
    nom: null,
    code: null,
    numeroCompte: null,
    status: null
  );

  static void setToken(TokenModel token) {
    final box = GetStorage();
    box.remove(XConstants.token);
    box.write(XConstants.token, token.toJson());
  }

  static void removeToken() {
    final box = GetStorage();
    box.remove(XConstants.token);
  }

  static TokenModel getToken() {
    final box = GetStorage();
    final token = box.read(XConstants.token);
    if (token != null && token != "") {
      final tokenModel = TokenModel.fromJson(token);
      return tokenModel;
    }
    return TokenModel.empty();
  }
}