import "package:flutter/material.dart";

class Facstudent extends StatelessWidget {
  final student_name;
  final timeworked;

  Facstudent({
    super.key,
    required this.student_name,
    required this.timeworked,
  });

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
              Text(student_name,
                  style: TextStyle(fontSize: 35, color: Colors.black)),
              Text(timeworked,
                  style: TextStyle(fontSize: 35, color: Colors.black)),
            ],
          )
        ],
      ),
    );
  }
}
