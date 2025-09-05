import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:billy/app/app.dart';

void main() async {

  /// Getx local storage
  await GetStorage.init();


  /// [only DEVMODE] remove all locals storages
  if(kDebugMode) {
    // GetStorage().erase();
  }

  runApp(const App());
}

