import 'dart:convert';
import 'package:get/get.dart';
import '../utils/constants.dart';

class HttpServices {
  String baseUrl=MAIN_URL;
  Future<Response> getItems({required String endpointUrl}) async {
    try {
      final response= await GetConnect().get('$baseUrl/$endpointUrl');
      print(response.body);
      return response;

    } catch (e) {
      print('Error: $e');
      return Response(body: json.encode({'message':e.toString()}),statusCode: 500);
    }
  }

  Future<Response> addItem ({required String endpoint,required dynamic data}) async {
    try {
      final response=await GetConnect().post('$baseUrl/$endpoint',data);
      print(response.body);
      return response;
    } catch (e) {
      print('Error: $e');
      return Response(body: json.encode({'message': e.toString()}), statusCode: 500);
    }
  }

}
