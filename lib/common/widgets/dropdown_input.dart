import 'package:billy/utils/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_platform_widgets/flutter_platform_widgets.dart';

class XDropDownInput extends StatelessWidget {
  final TextEditingController inputController;
  final String label;
  final List<PopupMenuOption> options;
  const XDropDownInput({super.key, required this.inputController, required this.label, required this.options});

  @override
  Widget build(BuildContext context) {
    return PlatformPopupMenu(
      options: options,
      icon: TextFormField(
        controller: inputController,
        textInputAction: TextInputAction.next,
        validator: (value) => XValidation.validateEmptyText(label, value),
        readOnly: true,
        onTap: null,
        decoration: InputDecoration(
          labelText: label,
          suffixIcon: const Icon(Icons.arrow_drop_down_outlined)
        ),
      ),
    );
  }
}