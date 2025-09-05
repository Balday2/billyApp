
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:billy/utils/helpers/helper_functions.dart';

class SearchInput extends StatelessWidget {
  final Function(String) onChanged;
  final String placeholder;
  final TextEditingController searchCtrl;
  final Function clearInput;
  final TextInputType kbType;
  
  const SearchInput({ 
    super.key, required this.onChanged,
    required this.searchCtrl,
    required this.placeholder,
    required this.clearInput(),
    this.kbType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
 
    if(Platform.isIOS){
      return CupertinoSearchTextField(
            controller: searchCtrl,
            placeholder: placeholder,
            onChanged: (value) => onChanged(value),
            onSuffixTap: () {clearInput();},
            prefixIcon: const Icon(Iconsax.search_normal),
            style: Theme.of(context).textTheme.labelSmall,
            padding: const EdgeInsets.fromLTRB(5, 10, 0, 10),
          );
    }
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5.0),
        color: XHelperFunctions.grey900or300(),
      ),
      height: 40.0,
      child: Row(
        children:[
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Icon(Iconsax.search_normal),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 18.0),
              child: Form(
                child: TextFormField(
                  decoration: InputDecoration(
                    suffixIcon: Visibility(
                      visible: searchCtrl.text != '',
                      child: const Icon(Icons.clear)
                    ),
                    border: InputBorder.none,
                    hintText: placeholder,
                  ),
                  controller: searchCtrl,
                  keyboardType: kbType,
                  onChanged: (value) => onChanged(value),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}