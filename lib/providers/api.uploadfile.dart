import 'dart:async';
import 'dart:io';

import 'package:billy/providers/api.exception.dart';
import 'package:billy/providers/api.response.dart';
import 'package:billy/utils/constants/constants.dart';
import 'package:http/http.dart' as http;

class UploadFile {
  final String file;
  final String endPoint;
  final String token;
  final String field;

  UploadFile({required this.endPoint, required this.token, required this.field, required this.file});

  Future<List> uploadFile() async {
    final headers = {
      'Content-Type': 'multipart/form-data',
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
    };

    final uri = Uri.parse(XConstants.uri + endPoint);
    final multipartRequest = http.MultipartRequest('POST', uri);
    multipartRequest.headers.addAll(headers);

    if (file.isNotEmpty) {
      final imageFile = await http.MultipartFile.fromPath(field, file);
      multipartRequest.files.add(imageFile);
    }

    try {
      final streamedResponse = await multipartRequest.send();
      var responseStream = await http.Response.fromStream(streamedResponse);
      return apiResponse(responseStream);
    } on TimeoutException catch (_) {
      throw TimeoutExceptionx('timeout', 408);
    } on SocketException {
      throw FetchDataException('No Internet connection', 500);
    } catch (e) {
      throw Exception('Failed to upload file: $e');
    }
  }
}
