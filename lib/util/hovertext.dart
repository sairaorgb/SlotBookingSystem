// ignore_for_file: prefer_const_constructors, sort_child_properties_last

import "package:flutter/material.dart";

typedef IntCallback = void Function(int data);

class Hovertext extends StatefulWidget {
  final name;
  // final index;
  final IntCallback reqfn;
  Hovertext({super.key, required this.name, required this.reqfn});

  @override
  State<Hovertext> createState() => _HovertextState();
}

class _HovertextState extends State<Hovertext> {
  bool ishovered = false;

  void reqfnht() {
    widget.reqfn;
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() {
        ishovered = true;
      }),
      onExit: (_) => setState(() {
        ishovered = false;
      }),
      child: GestureDetector(
        onTap: reqfnht,
        child: AnimatedDefaultTextStyle(
          child: Text(widget.name),
          duration: Duration(milliseconds: 200),
          style: TextStyle(
              fontSize: 35,
              fontWeight: FontWeight.w500,
              color: ishovered ? Colors.yellow[900] : Colors.black),
        ),
      ),
    );
  }
}
