import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';


class Custombuttonlang extends StatelessWidget {
  final String textbutton;
  final void Function()? onPressed;
  final Widget image;
  const Custombuttonlang({super.key,required this.textbutton, this.onPressed,required this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: EdgeInsets.symmetric(horizontal: 100),
        width: double.infinity,
        child:InkWell(
          onTap: onPressed,
          child: Container(
            height: 50,
            width: 70,
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Text(textbutton , style: TextStyle(fontWeight: FontWeight.bold,),
                  ),),
                Expanded(
                    flex: 1,
                    child: image),
              ],
            ),
          ),
        )
    );
  }
}