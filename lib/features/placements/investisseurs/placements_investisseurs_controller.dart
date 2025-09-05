
import 'package:billy/features/placements/investisseurs/models/placements_investisseur_details_model.dart';
import 'package:billy/features/placements/investisseurs/placements_investisseurs_repository.dart';
import 'package:billy/features/placements/investisseurs/models/placements_investisseurs_model.dart';
import 'package:get/get.dart';
import 'package:billy/providers/api.exception.dart';
import 'package:billy/providers/response_classify.dart';

class PlacementsInvestisseurController extends GetxController {

  static PlacementsInvestisseurController get instance => Get.find();
  Rx<ResponseClassify<dynamic>> investisseurs = ResponseClassify<dynamic>.completed(null).obs;
  Rx<ResponseClassify<dynamic>> details = ResponseClassify<dynamic>.completed(null).obs;


  @override
  void onReady() {
    super.onReady();
    getInvestisseurs();
  }


  Future<void> getInvestisseurs() async {
    investisseurs.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await PlacementsInvestisseurRepository.get()
      .then((value) {
        if(value != null){
          investisseurs.value = ResponseClassify<List<PlacementsInvestisseurModel>>.completed(PlacementsInvestisseurModel.investisseurListFromJson(value));
        }
      })
      .onError((AppException error, stackTrace) {
        investisseurs.value = ResponseClassify<String>.error(error.message);
      })
    );
  }

  Future<void> showDetails(String uuid) async {
    details.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await PlacementsInvestisseurRepository.show(uuid)
      .then((value) {
        if(value != null){
          details.value = ResponseClassify<PlacementsInvestisseurDetailsModel>.completed(PlacementsInvestisseurDetailsModel.detailsFromJson(value));
        }
      })
      .onError((AppException error, stackTrace) {
        details.value = ResponseClassify<String>.error(error.message);
      })
    );
  }

}