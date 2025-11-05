// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables
// suoper aristotle@iitpkd.ac.in and fa harley and ls emmaline@staff.iitpkd.ac.in, 122401001,elvis
import 'package:dbms_cif/pages/aboutus.dart';
import 'package:dbms_cif/pages/profile.dart';
import 'package:dbms_cif/pages/equipments.dart';
import 'package:dbms_cif/pages/homepage.dart';
import 'package:dbms_cif/util/login.dart';
import 'package:dbms_cif/util/requests.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: true,
      home: Homepage(),
      routes: {
        '/aboutus': (context) => AboutUs(),
        '/equipments': (context) => Equipments(),
      },
    );
  }
}
