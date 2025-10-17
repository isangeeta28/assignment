import 'package:assignmentapp/constants/app_constants.dart';
import 'package:assignmentapp/models/screen_data.dart';
import 'package:dio/dio.dart';

class ApiService{
  late Dio _dio;

  ApiService(){
    _dio = Dio(
      BaseOptions(
        baseUrl: AppConstants.baseUrl,
        connectTimeout: const Duration(seconds:30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          "Content-Type" : "Application/json",
          "Accept":"Application/json"

        }
      )
    );

    _dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true, error:true),);

  }

  // to get the data for the screens
  Future<ScreenData> getScreen() async{
    try{
      final response = await _dio.get(AppConstants.screenEndPoint);
      if(response.statusCode == 200){
        return ScreenData.fromJson(response.data);
      }else{
        throw DioException(requestOptions: response.requestOptions);
      }
    }catch(e){
      throw Exception(e);
    }
  }

  // to save the data of the user
  Future<Map<String, dynamic>> submitUserInfo({required String name, required String gender , required String dob, required String profession, required String skills}) async{
    try{
      final response = await _dio.post(AppConstants.submitEndPoint, data: {
        "name":name,
        "gender": gender,
        "dob": dob,
        "profession":profession,
        "skills":skills
      });
      if(response.statusCode == 200){
        return response.data;
      }else{
        throw DioException(requestOptions: response.requestOptions, message: "Failed to Submit");
      }
    }catch(e){
      throw Exception(e);
    }
  }

}