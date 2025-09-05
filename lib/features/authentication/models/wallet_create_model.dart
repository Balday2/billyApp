

class WalletCreateModel {
  String genre;
  String type;
  String nature;
  String signature;
  String typePiece;
  String categorie;
  String situation;
  WalletCreateModel({
    required this.genre,
    required this.type,
    required this.nature,
    required this.signature,
    required this.typePiece,
    required this.categorie,
    required this.situation,
  });

    // empty 
  static WalletCreateModel empty() => WalletCreateModel(
    genre: '',
    type: '',
    nature: '',
    signature: '',
    typePiece: '',
    categorie: '',
    situation: '',
  );

  WalletCreateModel copyWith({
    String? genre,
    String? type,
    String? nature,
    String? signature,
    String? typePiece,
    String? categorie,
    String? situation,
  }) {
    return WalletCreateModel(
      genre: genre ?? this.genre,
      type: type ?? this.type,
      nature: nature ?? this.nature,
      signature: signature ?? this.signature,
      typePiece: typePiece ?? this.typePiece,
      categorie: categorie ?? this.categorie,
      situation: situation ?? this.situation,
    );
  }

  // tojson 
  Map<String, dynamic> toJson() {
    return {
      "genre": genre,
      "type": type,
      "nature": nature,
      "signature": signature,
      "type_piece": typePiece,
      "categorie": categorie,
      "situation": situation,
    };
  }

}