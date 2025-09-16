import 'package:flutter/material.dart';
import 'package:learn_dio_auth/controller/auth_control.dart';
import 'package:learn_dio_auth/model/auth_model.dart';
import 'package:learn_dio_auth/view/home.dart';
import 'package:provider/provider.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}
class _LoginState extends State<Login> {
   TextEditingController usernameController=TextEditingController(text: 'emilys');
   TextEditingController passwordController=TextEditingController(text: 'emilyspass');
  @override
  Widget build(BuildContext context) {
    final provider=Provider.of<AuthProvider>(context);
    return Scaffold(
      appBar: AppBar(title: Text('HOME'),centerTitle: true,backgroundColor: Colors.amber,),
      body: Center(
        child: SizedBox(
          width: 400,
          height: 400,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
             children: [
              TextField(
                controller: usernameController,
                decoration: InputDecoration(border: OutlineInputBorder(),labelText: 'username'),),
              SizedBox(height: 10,),
              TextField(
                controller: passwordController,
                decoration: InputDecoration(border: OutlineInputBorder(),labelText: 'password'),),
              SizedBox(height: 20,),
              ElevatedButton(onPressed: ()async{
                 await provider.loggedIn(usernameController.text, passwordController.text);
                 if(provider.user!=null){
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>HomeScreen()));
                 }
              }, child: provider.isLoading ? const CircularProgressIndicator() : Text('Login')),
             ]  
          ),
        ),
      ),
    );
  }
}