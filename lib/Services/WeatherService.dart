import 'package:dio/dio.dart';
import 'package:toast/toast.dart';
import 'package:weather_app/Models/WheatherModels.dart';

class Weatherservice {
static Dio dio=Dio();
static Future<WeatherModel> getWheather(String cityName)async{
  try{
    Response response=await dio.get("https://api.weatherapi.com/v1/forecast.json?key=83fd82f0603846f2bc3140520231703&q=$cityName&days=1");
    return WeatherModel.fromJson(response.data);

  }on DioException catch(dioError){
    
    throw Exception(dioError);
  }catch(e){
    throw Exception(e);
  }
}
  
}