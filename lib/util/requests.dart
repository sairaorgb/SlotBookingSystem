// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, non_constant_identifier_names, prefer_const_constructors_in_immutables

import "dart:convert";

import "package:dbms_cif/util/button.dart";
import "package:dbms_cif/util/request_tile.dart";
import "package:flutter/material.dart";
import 'package:http/http.dart' as http;

class Request extends StatefulWidget {
  final String email;
  final List<Map<String, dynamic>> requests;
  // final List<Map<String, dynamic>> Function() requestsfn;

  Request({super.key, required this.email, required this.requests});

  @override
  State<Request> createState() => _RequestState();
}

class _RequestState extends State<Request> {
  void acceptfn(int index) {
    setState(() {
      widget.requests.removeAt(index);
      // Navigator.of(context).pop();
    });
  }

  void rejectfn(int index) {
    setState(() {
      widget.requests.removeAt(index);
      // Navigator.of(context).pop();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Button(
                Buttonname: "BACK",
                onpressed: () {
                  Navigator.pop(context);
                }),
            SizedBox(
              height: 100,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Requests: ",
                  style: TextStyle(
                      fontStyle: FontStyle.normal,
                      fontSize: 50,
                      fontWeight: FontWeight.bold,
                      color: Colors.yellow[800]),
                ),
                Text(
                  "supervisor.name",
                  style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w400,
                      color: Colors.black),
                )
              ],
            ),
            Expanded(
              child: ListView.builder(
                itemCount: widget.requests.length,
                itemBuilder: (BuildContext context, index) {
                  return Request_tile(
                    index: index,
                    acceptfn: acceptfn,
                    rejectfn: rejectfn,
                    args: widget.requests,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
