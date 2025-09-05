
import 'package:billy/features/entreprise/autresInfos/models/entreprise_autres_infos_model.dart';

class EntrepriseAutresInfosFormModel extends EntrepriseAutresInfosModel {

  EntrepriseAutresInfosFormModel({
    required String super.pays,
    required int super.geranExpose,
    required String super.souceActivite,
    required String super.revenuAnnuelMoyen,
    required String super.autreSource,
  });

  // tojson 
  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['pays_constitution'] = pays;
    data['gerant_politiquement_expose'] = geranExpose;
    data['source_activite_principale'] = souceActivite;
    data['revenu_annuel_moyen'] = revenuAnnuelMoyen;
    data['autres_sources_revenus'] = autreSource;
    return data;
  }
}