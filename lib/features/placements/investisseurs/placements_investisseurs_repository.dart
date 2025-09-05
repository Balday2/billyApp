

import 'package:billy/providers/api.provider.dart';
import 'package:billy/providers/api.request.dart';

class PlacementsInvestisseurRepository {

  static Future<dynamic> get() async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.get,
        endpoint: "placements/investisseurs/index",
      )
    );
  }

  static Future<dynamic> show(String uuid) async {
    return await APIProvider().request(
      APIRequest(
        method: HTTPMethod.get,
        endpoint: "placements/investisseurs/show/$uuid",
      )
    );
  }
}