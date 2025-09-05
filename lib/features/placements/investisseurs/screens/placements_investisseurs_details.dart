import 'package:billy/common/widgets/circular_progress.dart';
import 'package:billy/common/widgets/fetch_error.dart';
import 'package:billy/common/widgets/list_tiles.dart/line_tile.dart';
import 'package:billy/common/widgets/no_data_found.dart';
import 'package:billy/enums/response_enum.dart';
import 'package:billy/features/placements/investisseurs/models/placements_investisseur_details_model.dart';
import 'package:billy/features/placements/investisseurs/placements_investisseurs_controller.dart';
import 'package:billy/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:velocity_x/velocity_x.dart';

class PlacementsInvestisseurDetails extends StatelessWidget {
  const PlacementsInvestisseurDetails({super.key, required this.uuid});
  final String uuid;

  @override
  Widget build(BuildContext context) {
    final controller = PlacementsInvestisseurController.instance;
    controller.showDetails(uuid);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail de placement investisseur'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Obx(() {
            if(controller.details.value.status == ResponseEnum.loading) {
              return const XCircularProgress(color: XColors.black);
            }
            else if(controller.details.value.error != null) {
              return XFetchError(error: controller.details.value.error!);
            }
            PlacementsInvestisseurDetailsModel details = controller.details.value.data as PlacementsInvestisseurDetailsModel;
            if(details.infos!.uuid == null) {
              return const XNoDataFound();
            }
            
            return Column(
              children: [
                placementCard(details.placement!, context),
                const Divider(),
                transactionCard(details.transactions!, context)
              ]
            );
          })
        ),
      )
    );
  }


  Widget placementCard(InvestisseurPlacement model, BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Placement', style: Theme.of(context).textTheme.labelLarge),
            const Divider(),
            XLineTile2(title: 'Montant', subTitle: model.montant!),
            const Divider(),
            XLineTile2(title: 'Interet', subTitle: model.interet!),
            const Divider(),
            XLineTile2(title: 'Agence commission', subTitle: model.comissionAgence!),
            const Divider(),
            XLineTile2(title: 'Agence montant', subTitle: model.comissionAgenceMontant!),
            const Divider(),
            XLineTile2(title: 'Montant retour', subTitle: model.montantRetour!),
            const Divider(),
            XLineTile2(title: 'Montant net', subTitle: model.montantNet!),
            const Divider(),
            XLineTile2(title: 'Délai recouvrement', subTitle: model.delaiRecouvrement!),
          ],
        ),
      ),
    );
  }


    Widget transactionCard(List<InvestisseurTransactions> transactions, BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Transactions', style: Theme.of(context).textTheme.labelLarge),
            const Divider(),
            for(InvestisseurTransactions item in transactions)...[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(item.montant!, style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text(item.date!, style: Theme.of(context).textTheme.labelSmall),
                ],
              ),
              5.heightBox,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      if(item.type! == 'Entree')...[
                        Icon(Icons.arrow_downward, color: Colors.greenAccent.shade400),
                      ] else ...[
                        Icon(Icons.arrow_upward, color: Colors.redAccent.shade400),
                      ],
                      Text(item.reference!, style: Theme.of(context).textTheme.labelSmall),
                    ],
                  ),
                  Text(item.status!, style: Theme.of(context).textTheme.labelSmall),
                ],
              ),

              const Divider(),
            ]
          ],
        ),
      ),
    );
  }
}