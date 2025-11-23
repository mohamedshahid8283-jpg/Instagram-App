import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class UiHelper {
  static CustomTextButton({
    required String text,
    required VoidCallback callback,
  }) {
    return TextButton(
      onPressed: () {
        callback();
      },
      child: Text(text, style: TextStyle(fontSize: 12, color: Colors.blue)),
    );
  }

  static CustomTextField({
    required TextEditingController controller,
    required String text,
    required bool tohide,
    required TextInputType textinputtype,
  }) {
    return Container(
      height: 44,
      width: 343,
      decoration: BoxDecoration(
        color: Color(0xFF121212),
        border: Border.all(color: Colors.white),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 20),
        child: TextField(
          controller: controller,
          obscureText: tohide,
          keyboardType: textinputtype,
          decoration: InputDecoration(
            hintText: text,
            hintStyle: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.normal,
              color: Colors.white,
            ),
            border: InputBorder.none,
          ),
        ),
      ),
    );
  }

  static CustumImage({required String imgurl}) {
    return Image.asset("assets/Images/$imgurl");
  }
  static CustomButton({required VoidCallback callback,required String buttonname}){
    return SizedBox(
      height: 50,
      width: 343,
      child: ElevatedButton(onPressed: (){
        callback();
      }, style:ElevatedButton.styleFrom(backgroundColor: Color(0XFF3797EF),shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5)
      )),child: Center(child: Text(buttonname,style: TextStyle(fontSize: 14,color: Colors.white),))),
    );
  }
}
