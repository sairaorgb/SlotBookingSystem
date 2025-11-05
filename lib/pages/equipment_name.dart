// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, non_constant_identifier_names, prefer_interpolation_to_compose_strings, must_be_immutable

import "package:dbms_cif/util/button.dart";
import "package:dbms_cif/util/equip_book.dart";
import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter/widgets.dart";

class Eqname extends StatelessWidget {
  String equip_info = "";
  String equip_name = "";
  String faculty_incharge = "";
  String staff_incharge = "";
  Eqname({
    super.key,
    required this.equip_name,
    required this.faculty_incharge,
    required this.staff_incharge,
    this.equip_info = "Equipment's info is not yet added",
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Button(
                Buttonname: "BACK",
                onpressed: () {
                  Navigator.pop(context);
                }),
            Text(
              equip_name,
              style: TextStyle(
                  fontSize: MediaQuery.of(context).size.height * 0.06,
                  fontWeight: FontWeight.bold,
                  color: Colors.yellow[800]),
            ),
            Container(
              height: MediaQuery.of(context).size.height * 0.3,
              child: Text(
                equip_info,
                style: TextStyle(
                    fontSize: MediaQuery.of(context).size.height * 0.03,
                    color: Colors.grey),
              ),
            ),
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Faculty_incharge: ",
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: MediaQuery.of(context).size.height * 0.03,
                          fontWeight: FontWeight.bold),
                    ),
                    Text(
                      faculty_incharge,
                      style: TextStyle(
                          color: Colors.grey,
                          fontSize: MediaQuery.of(context).size.height * 0.03),
                    ),
                    Text(
                      "Staff_incharge: ",
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: MediaQuery.of(context).size.height * 0.03,
                          fontWeight: FontWeight.bold),
                    ),
                    Text(
                      staff_incharge,
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: MediaQuery.of(context).size.height * 0.03,
                      ),
                    ),
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.03,
                    ),
                    Button(
                        Buttonname: "BOOK NOW",
                        onpressed: () {
                          showDialog(
                              context: context,
                              builder: (context) {
                                return Equipbook();
                              });
                        })
                  ],
                ),
                SizedBox(
                  width: 900,
                ),
                Align(
                  alignment: Alignment.topCenter,
                  child: Container(
                    child: Image.asset(
                      '/home/sabar/personal/flutter/dbms_cif/lib/images/sampl.jpg',
                      fit: BoxFit.cover,
                      width: 300,
                      height: 300,
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
