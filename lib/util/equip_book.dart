// ignore_for_file: prefer_const_constructors, sort_child_properties_last

import 'package:dbms_cif/util/button.dart';
import 'package:dbms_cif/util/slot.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class Equipbook extends StatefulWidget {
  const Equipbook({super.key});

  @override
  State<Equipbook> createState() => _EquipbookState();
}

class _EquipbookState extends State<Equipbook> {
  // DateTime now = DateTime.now();
  // String dayofweek = now.weekday.toString();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Text(
            "EQUIPMENT_BOOKING",
            style: TextStyle(
                fontSize: MediaQuery.of(context).size.height * 0.03,
                fontWeight: FontWeight.bold,
                color: Colors.grey),
          ),
          SizedBox(height: MediaQuery.of(context).size.width * 0.02),
          Row(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Project Name:",
                    style: TextStyle(
                        fontSize: MediaQuery.of(context).size.width * 0.015,
                        fontWeight: FontWeight.w600),
                  ),
                  Container(
                    width: MediaQuery.of(context).size.width * 0.3,
                    child: TextField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15.0)),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Text(
                    "slot:",
                    style: TextStyle(
                        fontSize: MediaQuery.of(context).size.width * 0.015,
                        fontWeight: FontWeight.w600),
                  ),
                  Container(
                    width: MediaQuery.of(context).size.width * 0.3,
                    child: TextField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15.0)),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(
            height: 50,
          ),
          SizedBox(
            height: 800,
            width: 1400,
            child: Expanded(
              child: GridView.count(
                  physics: NeverScrollableScrollPhysics(),
                  crossAxisCount: 8,
                  childAspectRatio: 2.5,
                  children: List.generate(80, (index) {
                    if (index % 8 != 0 || index <= 7) {
                      return slottile(index: index);
                    } else if (index <= 7) {
                      return slottile(index: index, type: "label");
                    } else {
                      return slottile(index: index, type: "label");
                    }
                  })),
            ),
          )
          //SizedBox(height: MediaQuery.of(context).size.width * 0.02),
          // Row(
          //   mainAxisAlignment: MainAxisAlignment.center,
          //   children: [
          //     Button(
          //         Buttonname: "Back",
          //         onpressed: () {
          //           Navigator.pop(context);
          //         }),
          //     SizedBox(width: MediaQuery.of(context).size.width * 0.02),
          //     Button(Buttonname: "BOOK", onpressed: () {}),
          //   ],
          // )
        ],
      ),
    );
  }
}
