import 'package:flutter/material.dart';
import 'package:learn_dio_auth/model/userprofile_model.dart';
import 'package:learn_dio_auth/service/user_service.dart';

class UserProvider extends ChangeNotifier{
  List<UserProfile> users=[];
  bool isLoading=false;
  Future<void> getUsers() async{
    try{
      isLoading=true;
      notifyListeners();
      users=await UserService().getUsers();
    }catch(e){
      throw Exception('onnum parayandaa $e');
    }finally{
      isLoading=false;
      notifyListeners();
    }
  }
}