import 'dart:convert';
import 'package:http/http.dart';
import 'package:logger/logger.dart';
import '../../ui/controllers/auth_controller.dart';


class ApiCaller{
  static final Logger _logger = Logger();

 static Future<ApiResponse> getRequest({required String url}) async {
    try {
      Uri uri = Uri.parse(url);

      _logRequest(url);
      Response response = await get(uri, 
      // headers: {
      //   'content-type':'application/json',

      // },
   );
      _logResponse(url, response);
      
      _logger.i(url);
      print(response.statusCode);
      print(response.body);
      
      final int statusCode = response.statusCode;
      
      if(statusCode == 200 || statusCode == 201){
        //success
        final decodedData = jsonDecode(response.body);
        return ApiResponse(
            isSuccess: true,
            responseCode: statusCode,
            responseData: decodedData);
      }else {
        //failed
        final decodedData = jsonDecode(response.body);
        return ApiResponse(
            isSuccess: false,
            responseCode: statusCode,
            responseData: decodedData,
          
      
        );
      }
    } on Exception catch (e) {
      return ApiResponse(
          isSuccess: false,
          responseCode: -1,
          responseData: null,
          errorMassage: e.toString()
      );
    }
}

  static Future<ApiResponse> postRequest({required String url, Map<String, dynamic>? body}) async {
    try {
      Uri uri = Uri.parse(url);

  print('Access Token: ${AuthController.accessToken}');

      _logRequest(url, body: body);


      Response response = await post(uri,
          headers: {
            'Content-Type': 'application/json',
            'token': AuthController.accessToken ?? '',
          },
        body: jsonEncode(body),
      );
      _logResponse(url, response);

      _logger.i(url);
      print(response.statusCode);
      print(response.body);

      final int statusCode = response.statusCode;

      if(statusCode == 200 || statusCode == 201){
        //success
        final decodedData = jsonDecode(response.body);
        return ApiResponse(
            isSuccess: true,
            responseCode: statusCode,
            responseData: decodedData);
      }else {
        //failed
        final decodedData = jsonDecode(response.body);
        return ApiResponse(
            isSuccess: false,
            responseCode: statusCode,
            responseData: decodedData,


        );
      }
    } on Exception catch (e) {
      return ApiResponse(
          isSuccess: false,
          responseCode: -1,
          responseData: null,
          errorMassage: e.toString()
      );
    }
}

  
  static void _logRequest (String url, { Map<String, dynamic>? body}){
    _logger.i('URL => $url\n'
    'Request Body : $body');
  }

  static void _logResponse ( String url, Response response){
    _logger.i('URL => $url\n'
    'Status Code : ${response.statusCode}\n'
    'Body: ${response.body}');
  }
}

class ApiResponse{
  final bool isSuccess;
  final int responseCode;
  final dynamic responseData;
  final String? errorMassage;

  ApiResponse({
  required this.isSuccess,
  required this.responseCode,
  required this.responseData,
  this.errorMassage = 'Something Went Wrong',
});
}
