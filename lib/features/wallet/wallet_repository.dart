

import 'package:billy/providers/api.provider.dart';
import 'package:billy/providers/api.request.dart';

class WalletRepository {

  static Future<dynamic> get() async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.get,
        endpoint: "portefeuilles/info-portefeuille",
      )
    );
  }

}