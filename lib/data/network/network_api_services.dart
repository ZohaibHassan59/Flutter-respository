
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:movie_app/data/exceptions/app_exceptions.dart';
import 'package:movie_app/data/network/base_api_services.dart';

class NetworkApiServices implements BaseApiServices {
  @override
  Future<dynamic> getApi(String url) async{
    dynamic jsonResponse;
    try{
      final response = await http.get(Uri.parse(url))
          .timeout(Duration(seconds: 30));
      jsonResponse = returnResponse(response);

    } on SocketException{
      throw NoInternetException('');
    } on TimeoutException{
      throw RequestTimeOutException('');
    }
    return jsonResponse;
  }

  dynamic returnResponse(http.Response response){
    switch(response.statusCode){
      case 200:
        dynamic jsonResponse = jsonDecode(response.body);
        return jsonResponse;
      case 400:
        dynamic jsonResponse = jsonDecode(response.body);
        return jsonResponse;
        case 401:
        throw UnauthorizedException('');
      case 501:
        throw BadRequestException('');
    }
  }

}