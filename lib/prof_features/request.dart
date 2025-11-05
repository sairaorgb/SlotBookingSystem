// ignore_for_file: prefer_const_constructors

import "package:dbms_cif/util/button.dart";
import "package:flutter/material.dart";

class Staffrequest extends StatelessWidget {
  VoidCallback acceptfn;
  VoidCallback rejectfn;
  final Student_name;
  final equipment_name;
  final project_name;
  Staffrequest(
      {super.key,
      required this.Student_name,
      required this.equipment_name,
      required this.project_name,
      required this.acceptfn,
      required this.rejectfn});

  void sendacceptfn() {
    // acceptfn(index);
  }

  void sendrejectfn() {
    // rejectfn(index);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Column(
        children: [
          SizedBox(
            height: 40,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text(
                Student_name,
                style: TextStyle(fontSize: 35, color: Colors.black),
              ),
              Text(
                project_name,
                style: TextStyle(fontSize: 35, color: Colors.black),
              ),
              Text(
                equipment_name,
                style: TextStyle(fontSize: 35, color: Colors.black),
              ),
              Button(
                Buttonname: "ACCEPT",
                dcolor: Colors.green,
                onpressed: sendacceptfn,
              ),
              Button(
                  Buttonname: "REJECT",
                  dcolor: Colors.red,
                  onpressed: sendrejectfn)
            ],
          ),
        ],
      ),
    );
  }
}
