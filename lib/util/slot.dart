// ignore_for_file: sort_child_properties_last, camel_case_types, prefer_const_constructors

import "package:flutter/material.dart";

class slottile extends StatelessWidget {
  final index;
  final type;
  final label;
  const slottile({super.key, required this.index, this.type, this.label});

  @override
  Widget build(BuildContext context) {
    Map<int, String> weekname = {
      1: "sunday",
      2: "monday",
      3: "tuesday",
      4: "wednesday",
      5: "thursday",
      6: "friday",
      7: "saturday"
    };
    return Container(
        width: 50,
        decoration: BoxDecoration(
            color: Colors.white, border: Border.all(color: Colors.grey)),
        child: !(type == "label")
            ? Text(
                index.toString(),
              )
            : Text(
                weekname[index].toString(),
              ));
  }
}
