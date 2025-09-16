
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:learn_dio_auth/model/auth_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  late Dio dio;
  AuthService(){
     dio=Dio(BaseOptions(
      baseUrl: 'https://dummyjson.com',
    ));
  }

  Future<Auth?> login(String username,String password)async{
    final response=await dio.post('/auth/login',data: {'username':username,'password':password});
    if(response.statusCode==200){
      final user=Auth.fromJson(response.data);
      // log(response.data.toString());
      final prefs=await SharedPreferences.getInstance();
      prefs.setString('accessToken', user.accessToken);
      log(user.accessToken);
      return user;
    }
    return null;
   }
  Future<bool> tokenCheck() async{
    final prefs=await SharedPreferences.getInstance();
    return prefs.containsKey('accessToken');
   }
  Future<String?> getToken() async{
    final prefs=await SharedPreferences.getInstance();
    return prefs.getString('accessToken');
   }
  Future<void> removeToken() async{
    final prefs=await SharedPreferences.getInstance();
    await prefs.remove('accessToken');
  } 
}