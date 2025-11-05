// ignore_for_file: prefer_const_constructors

import "package:dbms_cif/util/button.dart";
import "package:dbms_cif/util/equiptile.dart";
import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter/widgets.dart";

class Equipments extends StatefulWidget {
  const Equipments({super.key});

  @override
  State<Equipments> createState() => _EquipmentsState();
}

class _EquipmentsState extends State<Equipments> {
  List<Map<String, dynamic>> equiplist = [
    {
      "equipment_name": "Equipment_name",
      "equipment_info": "Equipment's info is not yet added",
      "faculty_incharge": "Mr.x",
      "staff_incharge": "Mr.x"
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding:
            const EdgeInsets.only(top: 20, bottom: 30, left: 40, right: 40),
        child: Column(
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Align(
                alignment: Alignment.topLeft,
                child: Button(
                    Buttonname: "BACK",
                    onpressed: () {
                      Navigator.pop(context);
                    }),
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.07,
              ),
              Row(
                children: [
                  Text(
                    "EQUIPMENTS",
                    style: TextStyle(
                        color: Colors.yellow[800],
                        fontSize: MediaQuery.of(context).size.height * 0.06),
                  ),
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.32,
                  ),
                  Container(
                    width: MediaQuery.of(context).size.width * 0.4,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextField(
                        decoration: InputDecoration(
                            prefixIcon: Icon(Icons.search),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15.0))),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.03,
              ),
            ]),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.03,
            ),
            Expanded(
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 6, // Number of columns in the grid
                  mainAxisSpacing: MediaQuery.of(context).size.width *
                      0.01, // Spacing between rows
                  crossAxisSpacing: MediaQuery.of(context).size.width *
                      0.03, // Spacing between columns
                  childAspectRatio:
                      4.0, // Aspect ratio of items (width / height)
                ),
                itemCount: equiplist.length,
                itemBuilder: (BuildContext context, int index) {
                  return Equiptile(
                    equipment_name: equiplist[index]["equipment_name"],
                    equipment_info: equiplist[index]["equipment_info"],
                    faculty_incharge: equiplist[index]["faculty_incharge"],
                    staff_incharge: equiplist[index]["staff_incharge"],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
