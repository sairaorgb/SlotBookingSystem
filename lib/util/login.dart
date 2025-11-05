// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, non_constant_identifier_names, must_be_immutable, prefer_typing_uninitialized_variables

import "package:dbms_cif/util/button.dart";
import "package:flutter/material.dart";

class Login extends StatelessWidget {
  final email_name;
  final password;
  VoidCallback onlogin;

  Login({
    super.key,
    required this.email_name,
    required this.password,
    required this.onlogin,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: SizedBox(
        height: MediaQuery.of(context).size.height * 0.4,
        child: Column(
          children: [
            Text(
              "LOGIN",
              style: TextStyle(
                  fontSize: MediaQuery.of(context).size.width * 0.04,
                  fontWeight: FontWeight.bold,
                  color: Colors.yellow[900]),
            ),
            SizedBox(height: MediaQuery.of(context).size.width * 0.02),
            Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Text(
                      "EMAIL_ID:",
                      style: TextStyle(
                          fontSize: MediaQuery.of(context).size.width * 0.015,
                          fontWeight: FontWeight.w500),
                    ),
                    SizedBox(
                      width: 55,
                    ),
                    Container(
                      width: MediaQuery.of(context).size.width * 0.3,
                      child: TextField(
                        controller: email_name,
                        decoration: InputDecoration(
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15.0)),
                            hintText: "Enter you email here"),
                      ),
                    ),
                  ]),
                  Row(children: [
                    Text(
                      "PASSWORD:",
                      style: TextStyle(
                          fontSize: MediaQuery.of(context).size.width * 0.015,
                          fontWeight: FontWeight.w500),
                    ),
                    SizedBox(
                      width: 30,
                    ),
                    Container(
                      width: MediaQuery.of(context).size.width * 0.3,
                      child: TextField(
                        controller: password,
                        decoration: InputDecoration(
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15.0)),
                            hintText: "Enter you password here"),
                      ),
                    ),
                  ])
                ],
              ),
            ),
            SizedBox(height: MediaQuery.of(context).size.width * 0.02),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Button(
                    Buttonname: "BACK",
                    dheight: 35,
                    onpressed: () {
                      Navigator.pop(context);
                    }),
                SizedBox(width: MediaQuery.of(context).size.width * 0.02),
                Button(Buttonname: "LOGIN", dheight: 35, onpressed: onlogin)
              ],
            )
          ],
        ),
      ),
    );
  }
}
