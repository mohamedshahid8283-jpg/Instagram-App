import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shahid/Screens/login/loginscreen.dart';
import 'package:shahid/Widgets/uihelper.dart';

class SignUpscreen extends StatelessWidget {
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  TextEditingController Usernamecontroller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            UiHelper.CustumImage(imgurl: "logo.png"),
            SizedBox(height: 10),
            UiHelper.CustomTextField(
              controller: emailcontroller,
              text: "Email",
              tohide: false,
              textinputtype: TextInputType.emailAddress,
            ),
            SizedBox(height: 10),
            UiHelper.CustomTextField(
              controller: passwordcontroller,
              text: "Password",
              tohide: true,
              textinputtype: TextInputType.text,
            ),
            SizedBox(height: 10),
            UiHelper.CustomTextField(
              controller: Usernamecontroller,
              text: "Username",
              tohide: false,
              textinputtype: TextInputType.name,
            ),
            SizedBox(height: 30),
            UiHelper.CustomButton(callback: () {}, buttonname: 'Sign up'),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Already have an account",
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
                UiHelper.CustomTextButton(
                  text: "Sign in",
                  callback: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => LoginScreen()),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
