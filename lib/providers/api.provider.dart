

import 'dart:async';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:billy/models/token_model.dart';
import 'package:billy/providers/api.exception.dart';
import 'package:billy/providers/api.request.dart';
import 'package:billy/providers/api.response.dart';



class APIProvider {

  Future<http.Response> send(APIRequest request) async {

    // Add endpoinst to URL first
    request.endpoint != null ? request.url += request.endpoint! : '';


    // Add path parameters to URL 
    request.params != null ? request.url += request.params! : '';


    // Then add query parameters mandatory to URL
    if (request.query != null) {
      String queryString = '';
      request.query!.forEach((key, value) {
        queryString += '$key=$value&';
      });
      if (queryString.isNotEmpty) {
        queryString = queryString.substring(0, queryString.length - 1);
        request.url += '?$queryString';
      }
    }

    // Set headers
    final token = TokenModel.getToken().token;
    request.headers ??={
      'Accept': 'application/json',
      'Authorization': 'Bearer $token'
    };


    // if filles is not null 
    if (request.files != null && request.files!.isNotEmpty) {
      var multipartRequest = http.MultipartRequest(request.method.word, Uri.parse(request.url));
      multipartRequest.headers.addAll(request.headers!);

      // Ajouter les champs normaux
      if (request.body != null && request.body is Map<String, dynamic>) {
        request.body.forEach((key, value) {
          multipartRequest.fields[key] = value.toString();
        });
      }

      // Ajouter les fichiers
      for (var file in request.files!) {
        multipartRequest.files.add(await http.MultipartFile.fromPath(
          request.fileField ?? 'file', // field name for file
          file,
        ));
      }

      var streamedResponse = await multipartRequest.send().timeout(Duration(seconds: request.timeout!));
      return await http.Response.fromStream(streamedResponse);
    } else {
      request.headers!['Content-Type'] = 'application/json';
      // Set timeout
      request.timeout ??= 30; // 30 seconds 
      final uri = Uri.parse(request.url);
      switch (request.method) {
        case HTTPMethod.get:
          return http.get(uri, headers: request.headers).timeout(Duration(seconds: request.timeout!));
        case HTTPMethod.post:
          return http.post(uri, body: request.body, headers: request.headers).timeout(Duration(seconds: request.timeout!));
        case HTTPMethod.put:
          return http.put(uri, body: request.body, headers: request.headers).timeout(Duration(seconds: request.timeout!));
        case HTTPMethod.patch:
          return http.patch(uri, body: request.body, headers: request.headers).timeout(Duration(seconds: request.timeout!));
        case HTTPMethod.delete:
          return http.delete(uri, headers: request.headers).timeout(Duration(seconds: request.timeout!));
        default:
          throw Exception('Unsupported method: ${request.method}');
      }
    }

  }

  Future<dynamic> request(APIRequest request) async {
    try {
      final response = await send(request);
      return apiResponse(response);
    } on TimeoutException catch (_) {
      throw TimeoutExceptionx('timeout', 408);
    } on SocketException {
      throw FetchDataException('Pas de connexion internet', 500);
    }
  }

}