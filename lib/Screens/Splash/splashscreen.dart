import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shahid/Screens/login/loginscreen.dart';
import 'package:shahid/Widgets/uihelper.dart';

class SplashScreen extends StatefulWidget{
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
@override
void initState(){
   super.initState();
   Timer(Duration(seconds: 3), (){
     Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
   } );
}
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
          UiHelper.CustumImage(imgurl:"image 1.png"),

            UiHelper.CustumImage(imgurl:"logo.png")

        ],),
      ),
    );

  }
}

