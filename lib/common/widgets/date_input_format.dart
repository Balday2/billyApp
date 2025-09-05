import 'package:billy/utils/validators/validation.dart';
import 'package:flutter/material.dart';

class XDateInputFormat extends StatefulWidget {
  final TextEditingController dateController;
  final String label;
  final String caract;
  final bool ddMMYYYY;
  const XDateInputFormat({
    super.key, 
    required this.dateController, 
    required this.label,
    this.caract = '-',
    this.ddMMYYYY = false
  });

  @override
  State<XDateInputFormat> createState() => _XDateInputFormatState();
}

class _XDateInputFormatState extends State<XDateInputFormat> {

  String previousText = '';

  @override
  void initState() {
    super.initState();
    if(widget.ddMMYYYY){
      widget.dateController.addListener(_handleTextChangedDDMMYYYY);
    } else {
      widget.dateController.addListener(_handleTextChangedYYYYMMDD);
    }
  }

  _handleTextChangedDDMMYYYY() {
    String text = widget.dateController.text;
    if (text.length > 10) {
      text = text.substring(0, 10);
      widget.dateController.text = text;
      widget.dateController.selection = TextSelection.fromPosition(TextPosition(offset: widget.dateController.text.length));
    } else if ((text.length == 2 || text.length == 5) && !text.endsWith(widget.caract) && text.length > previousText.length) {
      widget.dateController.text = '$text${widget.caract}';
      widget.dateController.selection = TextSelection.fromPosition(TextPosition(offset: widget.dateController.text.length));
    }
    previousText = text;
  }

  _handleTextChangedYYYYMMDD(){
    String text = widget.dateController.text;
  
    // Limite la longueur du texte à 10 caractères
    if (text.length > 10) {
      text = text.substring(0, 10);
      widget.dateController.text = text;
      widget.dateController.selection = TextSelection.fromPosition(TextPosition(offset: widget.dateController.text.length));
    }
    
    // Ajoute le caractère de séparation '-' après l'année et le mois
    else if ((text.length == 4 || text.length == 7) && !text.endsWith(widget.caract) && text.length > previousText.length) {
      widget.dateController.text = '$text${widget.caract}';
      widget.dateController.selection = TextSelection.fromPosition(TextPosition(offset: widget.dateController.text.length));
    }
    
    previousText = text;
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.dateController,
      validator: (value) => XValidation.validateDateYYYYMMDD(widget.label, value, femal: 'e', caract: widget.caract),
      textInputAction: TextInputAction.next,
      keyboardType: TextInputType.datetime,
      decoration: InputDecoration(
        labelText: widget.label
      ),
    );
  }
}