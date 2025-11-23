import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shahid/Widgets/uihelper.dart';

class LoginScreen extends StatelessWidget{
  TextEditingController emailController=TextEditingController();
  TextEditingController passwordController=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("login screen"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Center( 
        child: Column(
          
          children: [
            UiHelper.CustumImage(imgurl: "logo.png"),
            UiHelper.CustomTextField(controller: emailController, text: "Email", tohide: false, textinputtype:TextInputType.text, ),
            UiHelper.CustomTextField(controller: passwordController, text: "password", tohide: true, textinputtype: TextInputType.text),

            Row(

              children: [
                Padding(padding: EdgeInsets.only(right: 20)),
                UiHelper.CustomTextButton(text: "Forgot password", callback: (){}),



              ],

            ),
            SizedBox(height: 20,),
            UiHelper.CustomButton(callback: (){}, buttonname: "LOG IN"),
            SizedBox(height: 20,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
              UiHelper.CustumImage(imgurl: "Shape.png"),
              UiHelper.CustomTextButton(text: "log in with Facabook", callback: (){})
            ],),
            SizedBox(height: 10,),
            Text("OR",style: TextStyle(fontSize: 12,fontWeight: FontWeight.w400),),
            SizedBox(height: 10,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
              Text("Don't have account?",style: TextStyle(fontSize: 14,color: Colors.black),),
              UiHelper.CustomTextButton(text: "Sign up", callback: (){})
            ],)




          ],
        ),
      ),
    );
  }
}