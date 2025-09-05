

import 'package:billy/features/placements/entreprises/models/placements_entreprise_details_model.dart';
import 'package:billy/features/placements/entreprises/placements_entreprises_repository.dart';
import 'package:billy/features/placements/entreprises/models/placements_entreprises_model.dart';
import 'package:get/get.dart';
import 'package:billy/providers/api.exception.dart';
import 'package:billy/providers/response_classify.dart';

class PlacementsEntrepriseController extends GetxController {

  static PlacementsEntrepriseController get instance => Get.find();
  Rx<ResponseClassify<dynamic>> entreprises = ResponseClassify<dynamic>.completed(null).obs;
  Rx<ResponseClassify<dynamic>> details = ResponseClassify<dynamic>.completed(null).obs;


  @override
  void onReady() {
    getEntreprises();
    super.onReady();
  }



  Future<void> getEntreprises() async {
    entreprises.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await PlacementsEntrepriseRepository.get()
      .then((value) {
        if(value != null){
          entreprises.value = ResponseClassify<List<PlacementsEntrepriseModel>>.completed(PlacementsEntrepriseModel.placementsEntrepriseListFromJson(value));
        }
      })
      .onError((AppException error, stackTrace) {
        entreprises.value = ResponseClassify<String>.error(error.message);
      })
    );
  }


  Future<void> showDetails(String uuid) async {
    details.value = ResponseClassify<String?>.loading();
    ResponseClassify<dynamic>.completed(
      await PlacementsEntrepriseRepository.show(uuid)
      .then((value) {
        if(value != null){
          details.value = ResponseClassify<PlacementsEntrepriseDetailsModel>.completed(PlacementsEntrepriseDetailsModel.detailsFromJson(value));
        }
      })
      .onError((AppException error, stackTrace) {
        details.value = ResponseClassify<String>.error(error.message);
      })
    );
  }

}