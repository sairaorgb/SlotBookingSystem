// ignore_for_file: prefer_const_constructors, non_constant_identifier_names

import "package:dbms_cif/pages/equipment_name.dart";
import "package:flutter/material.dart";

class Equiptile extends StatefulWidget {
  final String equipment_name;
  final String equipment_info;
  final String faculty_incharge;
  final String staff_incharge;

  const Equiptile(
      {super.key,
      required this.equipment_name,
      required this.equipment_info,
      required this.faculty_incharge,
      required this.staff_incharge});

  @override
  State<Equiptile> createState() => _EquiptileState();
}

class _EquiptileState extends State<Equiptile> {
  bool ishovered = false;
  @override
  Widget build(BuildContext context) {
    return Container(
      // height: MediaQuery.of(context).size.height * 0.0025,
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => Eqname(
                      equip_name: widget.equipment_name,
                      equip_info: widget.equipment_info,
                      faculty_incharge: widget.faculty_incharge,
                      staff_incharge: widget.staff_incharge,
                    )),
          );
        },
        child: MouseRegion(
          onEnter: (_) => {
            setState(() {
              ishovered = true;
            })
          },
          onExit: (_) => {
            setState(() {
              ishovered = false;
            })
          },
          child: Text(
            widget.equipment_name,
            style: TextStyle(
                fontSize: MediaQuery.of(context).size.height * 0.025,
                fontWeight: FontWeight.w600,
                color: ishovered ? Colors.yellow[800] : Colors.grey),
          ),
        ),
      ),
    );
  }
}
