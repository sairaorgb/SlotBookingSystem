// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import "package:dbms_cif/util/button.dart";
import "package:flutter/material.dart";

class AboutUs extends StatelessWidget {
  const AboutUs({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(13.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: Button(
                    Buttonname: "BACK",
                    onpressed: () {
                      Navigator.pop(context);
                    }),
              ),
              SizedBox(
                height: 100,
              ),
              Text(
                "ABOUT US",
                style: TextStyle(
                  color: Colors.yellow[800],
                  fontWeight: FontWeight.bold,
                  fontSize: 70,
                ),
              ),
              Text(
                "Central Instrumentation Facility (CIF) and Central Micro-Nano Fabrication Facility (CMFF) are two highly sophisticated research facilities \n set up by IIT Palakkad with the following essential objectives:\n1. To support high-quality research activities at IIT Palakkad by developing and maintaining the state of the art analytical and fabrication facilities.\n2. To foster research collaborations with other academic and industrial organizations.",
                style: TextStyle(
                  fontSize: 28,
                ),
              ),
              Text(
                "CONTACT US",
                style: TextStyle(
                  color: Colors.yellow[800],
                  fontWeight: FontWeight.bold,
                  fontSize: 65,
                ),
              ),
              Row(children: [
                Icon(
                  Icons.mail,
                  size: MediaQuery.of(context).size.height * 0.03,
                ),
                SizedBox(
                  width: 40,
                  height: 20,
                ),
                Text(
                  "iitpkd@smail.com",
                  style: TextStyle(
                      fontSize: MediaQuery.of(context).size.height * 0.03),
                )
              ]),
              Row(
                children: [
                  Icon(
                    Icons.call,
                    size: MediaQuery.of(context).size.height * 0.03,
                  ),
                  SizedBox(
                    width: 40,
                    height: 20,
                  ),
                  Text(
                    "+91 9999999999",
                    style: TextStyle(
                        fontSize: MediaQuery.of(context).size.height * 0.03),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
