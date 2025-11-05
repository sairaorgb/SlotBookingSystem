// ignore_for_file: prefer_const_constructors

import "package:flutter/material.dart";

class Facproject extends StatelessWidget {
  final projectname;
  final no_of_students;
  final funds_available;

  Facproject(
      {super.key,
      required this.projectname,
      required this.no_of_students,
      required this.funds_available});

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
              Text(no_of_students,
                  style: TextStyle(fontSize: 35, color: Colors.black)),
              Text(funds_available,
                  style: TextStyle(fontSize: 35, color: Colors.black)),
            ],
          )
        ],
      ),
    );
  }
}
