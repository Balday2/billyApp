import 'package:get/get.dart';

enum GenreEnum { 
  none, 
  dr, 
  m,
  mrs,
  miss 
}


Map<String, String> genreEnumMap = {
    "none": GenreEnum.none.name.tr,
    "dr": GenreEnum.dr.name.tr,
    "m": GenreEnum.m.name.tr,
    "mrs": GenreEnum.mrs.name.tr,
    "miss": GenreEnum.miss.name.tr,
  };

