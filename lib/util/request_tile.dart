// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, must_be_immutable

import 'package:dbms_cif/util/button.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class Request_tile extends StatelessWidget {
  List<Map<String, dynamic>> args;
  int index;
  void Function(int) acceptfn;
  void Function(int) rejectfn;
  Request_tile(
      {super.key,
      required this.index,
      required this.acceptfn,
      required this.rejectfn,
      required this.args});

  void sendacceptfn() {
    acceptfn(index);
  }

  void sendrejectfn() {
    rejectfn(index);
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
                "student_name",
                style: TextStyle(fontSize: 35, color: Colors.black),
              ),
              Text(
                "project_name",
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
