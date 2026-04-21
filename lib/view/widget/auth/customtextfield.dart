import 'package:flutter/material.dart';

import '../../../core/constant/color.dart';
class Customtextfield extends StatelessWidget {
  final String labeltext;
  final Widget icon;
  final String hint;
  final TextEditingController myController;
  final String? Function(String?) valid;
  final bool isNumber;
  final bool isobscure;
  final void Function()? onTapIcon;
  const Customtextfield({
    super.key,
    required this.labeltext,
    required this.icon,
    required this.hint,
    required this.myController,
    required this.valid,
    required this.isNumber,
    required this.isobscure,
    this.onTapIcon
  });

  @override
  Widget build(BuildContext context) {
    return  TextFormField(
      keyboardType: isNumber ? TextInputType.numberWithOptions(decimal: true) : TextInputType.text,
      obscureText:isobscure == null || isobscure == false ? false : true ,
      controller: myController,
      validator:valid ,
      decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(fontSize: 12),
          // filled: true,
          // fillColor: AppColor.green,

          floatingLabelBehavior: FloatingLabelBehavior.always,
          contentPadding: EdgeInsets.symmetric(vertical: 4,horizontal: 30),
          label: Container(margin: EdgeInsets.symmetric(horizontal: 7),
              child: Text(labeltext)),
          suffixIcon: InkWell(
              onTap:onTapIcon ,
              child: icon),
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: BorderSide(
                color: AppColor.blue,
              )
          )
      ),
    );
  }
}