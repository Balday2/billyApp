
import 'dart:convert';

import 'package:billy/common/widgets/loaders/loaders.dart';
import 'package:billy/features/authentication/screens/login/login_screen.dart';
import 'package:billy/models/token_model.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:http/http.dart' as http;


class XHelperFunctions {

  static Color? getColors(String color) {
    if(color == 'Green'){
      return Colors.green;
    }
    if(color == 'Red'){
      return Colors.red;
    }
    if(color == "Pink"){
      return Colors.pink;
    }
    if(color == 'Blue'){
      return Colors.blue;
    }
    if(color == 'Black'){
      return Colors.black;
    }
    if(color == "Yellow"){
      return Colors.yellow;
    }
    if(color == 'Grey'){
      return Colors.grey;
    }
    if(color == 'Purple'){
      return Colors.purple;
    }
    if(color == "Teal"){
      return Colors.teal;
    }
    if(color == 'Amber'){
      return Colors.amber;
    }
    if(color == 'White'){
      return Colors.white;
    }
    if(color == "Indigo"){
      return Colors.indigo;
    }
    return null;
  }

  void showSnackBar(String message){
    ScaffoldMessenger.of(Get.context!).showSnackBar(
      SnackBar(content: Text(message))
    );
  }

  /// Returns a color value based on the dark mode setting. If dark mode is enabled, 
  /// returns Colors.grey[800], otherwise returns Colors.grey[300].
  static Color grey900or300() {
    final isDark = XHelperFunctions.isDarkMode(Get.context!);
    return isDark ? Colors.grey[900]! : Colors.grey[300]!;
  }

  static void showAlert(String title, String message) {
    showDialog(
      context: Get. context!, 
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text (message), 
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context). pop(),
              child: const Text('0K'),
            ),
          ]
        );
      }
    );
  }

  static String truncateText(String text, int maxLength){
    if(text.length <= maxLength){
      return text;
    } else {
      return text.substring(0, maxLength);
    }
  }

  static bool isDarkMode(BuildContext context){
    return Theme.of(context).brightness == Brightness.dark;
  }

  static screenSize() {
    return MediaQuery.of(Get.context!).size;
  }

  static screenHeight() {
    return MediaQuery.of(Get.context!).size.height;
  }

  static screenWidth() {
    return MediaQuery.of(Get.context!).size.width;
  }

  static String getFormattedDate(DateTime date, {String format = 'dd MMM YVYY'}) {
    return DateFormat(format).format(date);
  }
  static List<T> removeDuplicates<T>(List<T> list) {
    return list.toSet().toList();
  }

  static List<Widget> wrapWidgets(List<Widget> widgets, int rowSize) {
    final wrappedList = <Widget> [];
    for (var i = 0; i < widgets.length; i += rowSize) {
      final rowChildren = widgets. sublist(i, i + rowSize > widgets.length ? widgets.length : i + rowSize);
      wrappedList.add (Row(children: rowChildren));
    }
    return wrappedList;
  }

  static Future<XFile?> uploadImage() async {
    final image = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      imageQuality: 70,
      maxHeight: 512,
      maxWidth: 512,
    );
    return image;
  }

  static String getSortName(String? name) {
    if (name != null) {
      List<String> nameSplit = name.split(' ');
      String initials = '';
      initials = nameSplit[0][0] + nameSplit[nameSplit.length - 1][0];
      return initials.toUpperCase();
    }
    return '?';
  }

  static bool isJsonParsable(http.Response response) {
    try { jsonDecode(response.body); } 
      catch (e) {return false;}
    return true;
  }


  static when401GotoLogin(int? code) {
    if(code == 401) {
      XLoaders.errorSnackBar(title: 'Authentification', message: 'Votre session a expirée');
      // remove token 
      TokenModel.removeToken();
      Get.offAll(() => const LoginScreen());
    }
  }

  static dismissFocusCheckFormKey(BuildContext context, GlobalKey<FormState> formKey, Function callback) {
    FocusScope.of(context).requestFocus(FocusNode());
    if (!formKey.currentState!.validate()) {
      return;
    }
    formKey.currentState!.save();
    () async {
      await callback();
    }();
  }

  static String reformatDate(String dateStr) {
    // Parse the date string from 'dd-MM-yyyy' format
    DateFormat inputFormat = DateFormat('dd-MM-yyyy');
    DateTime date = inputFormat.parse(dateStr);

    // Format the date to 'yyyy-dd-MM' format
    DateFormat outputFormat = DateFormat('yyyy-MM-dd');
    String reformattedDate = outputFormat.format(date);

    return reformattedDate;
  }

  static Color getColorFromStatut(String statut) {
    switch (statut.toLowerCase()) {
      case 'examen':
        return Colors.yellowAccent;
      case 'traitement':
        return Colors.purpleAccent;
      case 'actif':
        return Colors.greenAccent;
      case 'terminer':
        return Colors.blueAccent;
      case 'rejeter':
        return Colors.redAccent;
      default:
        return Colors.black;
    }
  }

}