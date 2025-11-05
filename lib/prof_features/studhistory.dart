// ignore_for_file: prefer_final_literals_to_create_immutables, prefer_final_finalructors, prefer_const_literals_to_create_immutables, prefer_const_constructors, non_constant_identifier_names, prefer_const_constructors_in_immutables, prefer_typing_uninitialized_variables

import "package:flutter/material.dart";

class Historytile extends StatelessWidget {
  final equipname;
  final status;
  final date;
  final from_time;
  final to_time;
  Historytile(
      {super.key,
      required this.equipname,
      required this.status,
      required this.date,
      required this.from_time,
      required this.to_time});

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
              Text(equipname,
                  style: TextStyle(fontSize: 35, color: Colors.black)),
              Text(date, style: TextStyle(fontSize: 35, color: Colors.black)),
              Text(from_time,
                  style: TextStyle(fontSize: 35, color: Colors.black)),
              Text(to_time,
                  style: TextStyle(fontSize: 35, color: Colors.black)),
              Text(status, style: TextStyle(fontSize: 35, color: Colors.black)),
            ],
          )
        ],
      ),
    );
  }
}
