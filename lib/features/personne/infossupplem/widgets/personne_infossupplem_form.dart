import 'package:billy/common/widgets/date_input_format.dart';
import 'package:billy/common/widgets/dropdown.dart';
import 'package:billy/common/widgets/fullbutton_loading.dart';
import 'package:billy/enums/response_enum.dart';
import 'package:billy/features/personne/infossupplem/personne_infossupplem_controller.dart';
import 'package:billy/utils/constants/sizes.dart';
import 'package:billy/utils/helpers/helper_functions.dart';
import 'package:billy/utils/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PersonneInfosSupplemForm extends StatelessWidget {
  const PersonneInfosSupplemForm({super.key, this.toEdit = false});
  final bool toEdit;

  @override
  Widget build(BuildContext context) {
    final controller = PersonneInfosSupplemController.instance;
    return Scaffold(
      appBar: AppBar(
        title: toEdit 
          ? const Text('Modifier les informations')
          : const Text('Modifier les informations'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              form(),
              const SizedBox(height: XSizes.spaceBtwSections),
              Obx(() => XFullButtonWithLoading(
                  onPressed: () {
                    XHelperFunctions.dismissFocusCheckFormKey(context, controller.infosSupplemFormKey, () async {
                      if(toEdit){
                        controller.updateInfosSupplem();
                      } else {
                        // controller.addInfosSupplem();
                      }
                    });
                  },
                  title: 'Enregistrer',
                  loading: controller.infosSupplemAction.value.status == ResponseEnum.loading
                )
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget form() {
    final controller = PersonneInfosSupplemController.instance;
    return Form(
      key: controller.infosSupplemFormKey,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 0),
        child: Column(
          children: [
        

            XDateInputFormat(dateController: controller.dateNaissance, label: 'Date de naissance'),

            const SizedBox(height: XSizes.spaceBtwInputFields),

            TextFormField(
              controller: controller.lieuNaissance,
              textInputAction: TextInputAction.next,
              validator: (value) => XValidation.validateEmptyText('lieu de naissance', value),
              decoration: const InputDecoration(
                labelText: 'lieu de naissance'
              ),
            ),

            const SizedBox(height: XSizes.spaceBtwInputFields),
            XDropDown(
              onClick: (v) { controller.situationMatrimoniale.text = v; },
              defaultValue: controller.situationMatrimoniale.text,
              label: 'Situation  matrimoniale',
              valuesMap: const {
                'Veuf(ve)': 'Veuf(ve)', 
                'Marié(e)': 'Marié(e)',
                'Divorcé(e)': 'Divorcé(e)',
                'Célibataire': 'Célibataire',
              },
            ),

            const SizedBox(height: XSizes.spaceBtwInputFields),
            TextFormField(
              controller: controller.nationalite,
              textInputAction: TextInputAction.next,
              validator: (value) => XValidation.validateEmptyText('nationalité', value, femal: 'e'),
              decoration: const InputDecoration(
                labelText: 'nationalité'
              ),
            ),

            const SizedBox(height: XSizes.spaceBtwInputFields),
            XDropDown(
              onClick: (v) { controller.genre.text = v; },
              defaultValue: controller.genre.text,
              label: 'Genre',
              valuesMap: const {
                'Masculin': 'Masculin', 
                'Feminin': 'Feminin'
              },
            ),


            const SizedBox(height: XSizes.spaceBtwInputFields),
            XDropDown(
              onClick: (v) { controller.typePieceIdentite.text = v; },
              defaultValue: controller.typePieceIdentite.text,
              label: 'Type de piece d\'identité',
              valuesMap: const {
                'Passport': 'Passport', 
                'CIN': 'CIN',
                'Autres': 'Autres',
              },
            ),
        
        
          ],
        ),
      ),
    );
  }
}