// ignore_for_file: prefer_const_constructors, non_constant_identifier_names, prefer_typing_uninitialized_variables

import "package:flutter/material.dart";

class Studproject extends StatelessWidget {
  final projectname;
  final no_of_hours;

  Studproject(
      {super.key, required this.projectname, required this.no_of_hours});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Column(
        children: [
          SizedBox(
            height: 30,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text(projectname,
                  style: TextStyle(fontSize: 35, color: Colors.black)),
              Text(no_of_hours,
                  style: TextStyle(fontSize: 35, color: Colors.black)),
            ],
          )
        ],
      ),
    );
  }
}
