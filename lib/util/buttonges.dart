import "package:flutter/material.dart";

class Buttonges extends StatelessWidget {
  double dheight;
  Color dcolor;
  String Buttonname = "";
  VoidCallback onpressed;
  Buttonges(
      {super.key,
      required this.Buttonname,
      required this.onpressed,
      this.dheight = 30.0,
      this.dcolor = Colors.yellow});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Container(
        height: dheight,
        color: (dcolor == Colors.yellow ? Colors.yellow[900] : dcolor),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
        child: Text(
          Buttonname,
          style: TextStyle(color: Colors.white, fontSize: dheight - 2.0),
        ),
      ),
    );
  }
}
