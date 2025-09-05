
import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:billy/providers/api.exception.dart';
import 'package:billy/utils/helpers/helper_functions.dart';



  String errorMessage(http.Response response){
    if(XHelperFunctions.isJsonParsable(response)){
      if(jsonDecode(response.body)['message'] != null){
        return jsonDecode(response.body)['message'].toString();
      }
      else if(jsonDecode(response.body)['error'] != null){
        return jsonDecode(response.body)['error'].toString();
      }
    }
    return "An unknown error has occurred";
  }

  ///Http [Response]
  dynamic apiResponse(http.Response response){
    switch(response.statusCode){
      case 201:
      case 200:
        {
          if(XHelperFunctions.isJsonParsable(response)){
            return response.body;
          }
          throw FetchDataException('Error accured while communicating', 500, "Data format not available");
        }
      case 400:
        throw BadRequestException("Bad request to the server", 400, errorMessage(response));
      case 500:
        throw FetchDataException('A server error has occured', 500, errorMessage(response));
      case 410:
        throw FetchDataException('Compte invalide', 410, errorMessage(response));
      case 404:
        throw FetchDataException("Not found endpoint", 404, errorMessage(response));
      case 401: 
        throw UnauthorisedException('Unauthorised', 401, errorMessage(response));
      case 408:
        throw TimeoutExceptionx('La durée de la requete a expirée', 408, errorMessage(response));
      default:
        throw FetchDataException('Error accured while communicating', 500, errorMessage(response) );
    }
  }