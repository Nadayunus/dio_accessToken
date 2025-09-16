import 'package:flutter/material.dart';
import 'package:learn_dio_auth/controller/auth_control.dart';
import 'package:learn_dio_auth/controller/user_control.dart';
import 'package:learn_dio_auth/view/login.dart';
import 'package:provider/provider.dart';

void main(){
  runApp(
    MultiProvider(providers: [
      ChangeNotifierProvider(create: (context)=> AuthProvider()),
      ChangeNotifierProvider(create: (context)=> UserProvider()),
    ],
    child: const MyApp(),)
  );
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Login(),
    );
  }
}