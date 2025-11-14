
import 'package:dio/dio.dart';

 class DioHelper{
   static  late Dio dio;
  static init(){
    dio=Dio(
      BaseOptions(
        baseUrl:'http://192.168.1.108:8000/api/',
        receiveDataWhenStatusError: true,
        headers: {
          'Accept':'application/json',
        },
      ),
    );
  }
  static Future<Response?>getData({
    required String url,
     Map<String,dynamic>?query,
    String ?token,
})async{
    dio?.options.headers= {
      'Authorization': 'Bearer $token',
      'Accept':'application/json',
    };
    return await dio?.get(
      url,
      queryParameters: query,
    );
  }
   static Future<Response> postData({
     required String url,
      Map<String,dynamic>?query,
     required Map<String,dynamic>data,
     String? token,
 })async{
    dio.options.headers= {
      'Authorization': 'Bearer $token',
    };
    return dio.post(
      url,
      queryParameters: query,
        data: data,
    );
   }
}