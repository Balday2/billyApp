import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_vector_icons/flutter_vector_icons.dart';
import 'package:get/get.dart';
import 'package:billy/utils/constants/sizes.dart';
import 'package:billy/utils/helpers/helper_functions.dart';
import 'package:billy/utils/validators/validation.dart';

class XDropDown extends StatelessWidget {
  XDropDown({super.key, required this.onClick, required this.label, this.valuesList, this.valuesMap, this.defaultValue})
      : assert((valuesList != null && valuesMap == null) || (valuesList == null && valuesMap != null), 'Provide either valuesList or valuesMap, but not both');

  final Null Function(String v) onClick;
  final String label;
  final String? defaultValue;
  final List<String>? valuesList;
  final Map<String, String>? valuesMap;
  final selectedValue = TextEditingController();

  @override
  Widget build(BuildContext context) {
    assert((valuesList != null && valuesMap == null) || (valuesList == null && valuesMap != null), 'Provide either valuesList or valuesMap, but not both');

    final items = valuesList != null
        ? valuesList!.map((value) => MapEntry(value, value)).toList()
        : valuesMap!.entries.toList();

    if(defaultValue != null){
      selectedValue.text = defaultValue!;
    }

    return TextFormField(
      textInputAction: TextInputAction.next,
      validator: (value) => XValidation.validateEmptyText(label, value),
      decoration: InputDecoration(
        labelText: label,
        suffixIcon: const Icon(Feather.chevron_down, size: 20.0, color: Colors.grey,)
      ),
      controller: selectedValue,
      readOnly: true,
      onTap: () {
        if (Platform.isIOS) {
          showCupertinoModalPopup(
            context: context,
            builder: (BuildContext context) => CupertinoActionSheet(
              title: Text(label),
              actions: <Widget>[
                for (final entry in items) ...[
                  CupertinoActionSheetAction(
                    onPressed: () {
                      selectedValue.text = entry.value;
                      onClick(entry.key);
                      Navigator.pop(context);
                    },
                    child: Text(entry.value),
                  ),
                ],
              ],
              cancelButton: CupertinoActionSheetAction(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('Annuler', style: TextStyle(color: Colors.redAccent))
              ),
            ),
          );
        } else {
          Get.bottomSheet(
            backgroundColor: XHelperFunctions.grey900or300(),
            Wrap(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(label),
                      Divider(color: Colors.grey[500]),
                      const SizedBox(height: XSizes.thenSpace),
                      for (final entry in items) ...[
                        Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: InkWell(
                            onTap: (){
                              selectedValue.text = entry.value;
                              onClick(entry.key);
                              Get.back();
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(entry.value, style: Theme.of(context).textTheme.titleSmall),
                                const Icon(Icons.chevron_right, size: 15.0,)
                              ],
                            ),
                          ),
                        ),
                        const Divider(),
                      ],
                    ],
                  ),
                )
              ],
            )
          );
        }
      },
    );
  }
}
