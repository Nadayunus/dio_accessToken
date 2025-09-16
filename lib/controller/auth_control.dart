import 'package:flutter/material.dart';
import 'package:learn_dio_auth/model/auth_model.dart';
import 'package:learn_dio_auth/service/auth_service.dart';

class AuthProvider extends ChangeNotifier{
  Auth? user;
  bool isLoading=false;

  Future<void> loggedIn(String username,String password) async{
    try{
      isLoading=true;
      notifyListeners();
      user=await AuthService().login(username, password);

    }catch(e){
      throw Exception('Excaption in log in $e');
    }finally{
      isLoading=false;
      notifyListeners();
    }
   }
  Future<void> loggedOut() async{
    try{
      await AuthService().removeToken();
      user=null;
      notifyListeners();
    }catch(e){
      throw Exception('Failed to logout $e');
    }
  }
}