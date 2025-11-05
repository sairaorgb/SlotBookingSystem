// ignore_for_file: must_be_immutable, non_constant_identifier_names

import "package:flutter/material.dart";

class Button extends StatelessWidget {
  double dheight;
  Color dcolor;
  String Buttonname = "";
  VoidCallback onpressed;
  Button(
      {super.key,
      required this.Buttonname,
      required this.onpressed,
      this.dheight = 30.0,
      this.dcolor = Colors.yellow});

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      height: dheight,
      onPressed: onpressed,
      color: (dcolor == Colors.yellow ? Colors.yellow[900] : dcolor),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
      child: Text(
        Buttonname,
        style: TextStyle(color: Colors.white, fontSize: dheight - 2.0),
      ),
    );
  }
}
