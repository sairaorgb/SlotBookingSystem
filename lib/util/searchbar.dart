// ignore_for_file: prefer_const_constructors

import "package:flutter/material.dart";

class Searchbar extends StatefulWidget {
  final TextEditingController searchtext;
  const Searchbar({super.key, required this.searchtext});

  @override
  State<Searchbar> createState() => _SearchbarState();
}

class _SearchbarState extends State<Searchbar> {
  @override
  Widget build(BuildContext context) {
    return TextField();
  }
}
