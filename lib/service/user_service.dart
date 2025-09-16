import 'package:dio/dio.dart';
import 'package:learn_dio_auth/model/userprofile_model.dart';

class UserService {
  late Dio dio;
  UserService(){
     dio=Dio(BaseOptions(
      baseUrl: 'https://dummyjson.com',
     ));
  }
  Future<List<UserProfile>> getUsers() async{
    final reponse=await dio.get('/users');
    List data=reponse.data;
    return data.map((p)=>UserProfile.fromJSon(p)).toList();
  }
}