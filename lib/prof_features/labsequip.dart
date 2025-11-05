import "package:flutter/material.dart";

class Labsequip extends StatelessWidget {
  final equipment_name;
  final condition;
  const Labsequip(
      {super.key, required this.equipment_name, required this.condition});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Column(
        children: [
          SizedBox(
            height: 30,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                width: 30,
              ),
              Text(equipment_name,
                  style: TextStyle(fontSize: 35, color: Colors.black)),
              SizedBox(
                width: 220,
              ),
              Text(condition,
                  style: TextStyle(fontSize: 35, color: Colors.black)),
            ],
          )
        ],
      ),
    );
  }
}
