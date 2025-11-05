// ignore_for_file: prefer_const_constructors, non_constant_identifier_names, prefer_typing_uninitialized_variables

import "dart:convert";
import "package:http/http.dart" as http;
import "package:dbms_cif/prof_features/facproject.dart";
import "package:dbms_cif/prof_features/facstudent.dart";
import "package:dbms_cif/prof_features/labsequip.dart";
import "package:dbms_cif/prof_features/request.dart";
import "package:dbms_cif/prof_features/studhistory.dart";
import "package:dbms_cif/prof_features/studproject.dart";
import "package:dbms_cif/util/button.dart";
import "package:dbms_cif/util/hovertext.dart";
import "package:flutter/material.dart";

class Profilek extends StatefulWidget {
  final user_name;
  final profile_role;
  final user_email;
  final user_id;

  const Profilek(
      {super.key,
      required this.user_id,
      required this.profile_role,
      required this.user_name,
      required this.user_email});

  @override
  State<Profilek> createState() => _ProfilekState();
}

class _ProfilekState extends State<Profilek> {
  int tileno = 0;
  var commonurl = "http://10.32.6.118:8000/api";
  List<Map<String, dynamic>> content_tiles = [];

  Future<String> futstaff(String email, String url) async {
    final Map<String, dynamic> requestData = {'email': email};

    var response = await http.post(
      Uri.parse(url),
      headers: {'Content-type': 'application/json'},
      body: json.encode(requestData), // Use the map here
    );

    return response.body;
  }

  Future<String> futstud(int user_id, String url) async {
    final Map<String, dynamic> requestData = {'student_id': user_id};

    var response = await http.post(
      Uri.parse(url),
      headers: {'Content-type': 'application/json'},
      body: json.encode(requestData), // Use the map here
    );

    return response.body;
  }

  void get_all() async {
    try {
      var jsonstring =
          await futstaff(widget.user_email, "$commonurl/equipment/all");
      var jsondecoded = jsonDecode(jsonstring);
      content_tiles = jsondecoded["equipment_list"];
      print(content_tiles);
    } catch (error) {}
  }

  void req_all() {
    setState(() {
      get_all();
    });
  }

  void get_email(String url) async {
    try {
      var jsonstring = await futstaff(widget.user_email, url);
      var jsondecoded = jsonDecode(jsonstring);
      content_tiles = jsondecoded["request_list"];
      if (content_tiles == []) {
        content_tiles = [
          {
            "equipment_name": "equipment",
            "project_name": "project",
            "student_id": "5666"
          }
        ];
      }
    } catch (error) {}
  }

  void get_id(String url) async {
    var jsonstring = await futstaff(widget.user_id, url);
    var jsondecoded = jsonDecode(jsonstring);
    content_tiles = jsondecoded["request_list"];
  }

  void reqfn(int index) {
    if (index == 1) {
      get_id("$commonurl/profile/history");
    } else if (index == 2) {
      get_id("$commonurl/profile/student_details");
    } else if (index == 3) {
      get_email("$commonurl/faculty_incharge/students");
    } else if (index == 4) {
      get_email("$commonurl/faculty_incharge/projects");
    } else if (index == 5) {
      get_email("$commonurl/faculty_incharge/requests");
    } else if (index == 6) {
      get_email("$commonurl/equipment/all");
    } else if (index == 7) {
      get_email("$commonurl/lab_incharge/reqeusts");
    } else if (index == 8) {
      get_email("$commonurl/supervisor/reqeusts");
    }
    setState(() {
      tileno = index;
    });
  }

  void reqfnsp() {
    print("saba");
    get_email("$commonurl/supervisor/requests");
    setState(() {
      tileno = 8;
    });
  }

  Widget buildcontent() {
    if (tileno == 1 || (tileno == 0 && widget.profile_role == "student")) {
      return Column(children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Text("Equipment_name",
                style: TextStyle(
                    fontSize: 35,
                    color: Colors.yellow[900],
                    fontWeight: FontWeight.w500)),
            Text("Date",
                style: TextStyle(
                    fontSize: 35,
                    color: Colors.yellow[900],
                    fontWeight: FontWeight.w500)),
            Text("from_time",
                style: TextStyle(
                    fontSize: 35,
                    color: Colors.yellow[900],
                    fontWeight: FontWeight.w500)),
            Text("to_time",
                style: TextStyle(
                    fontSize: 35,
                    color: Colors.yellow[900],
                    fontWeight: FontWeight.w500)),
            Text("request_statusCode",
                style: TextStyle(
                    fontSize: 35,
                    color: Colors.yellow[900],
                    fontWeight: FontWeight.w500))
          ],
        ),
        Expanded(
          child: ListView.builder(
              itemCount: content_tiles.length,
              itemBuilder: (BuildContext context, index) {
                return Historytile(
                  equipname: content_tiles[index]["equipment_name"],
                  status: content_tiles[index]["request_status"],
                  from_time: content_tiles[index]["from_time"],
                  to_time: content_tiles[index]["to_time"],
                  date: content_tiles[index]["date"],
                );
              }),
        ),
      ]);
    } else if (tileno == 2) {
      return Column(children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Text("Project_name",
                style: TextStyle(
                    fontSize: 35,
                    color: Colors.yellow[900],
                    fontWeight: FontWeight.w500)),
            Text("Hours_worked",
                style: TextStyle(
                    fontSize: 35,
                    color: Colors.yellow[900],
                    fontWeight: FontWeight.w500)),
          ],
        ),
        Expanded(
          child: ListView.builder(
              itemCount: content_tiles.length,
              itemBuilder: (BuildContext context, index) {
                return Studproject(
                  projectname: content_tiles[index]["project_name"],
                  no_of_hours: content_tiles[index]["total_hours"],
                );
              }),
        ),
      ]);
    } else if (tileno == 3 ||
        (tileno == 0 && widget.profile_role == "faculty")) {
      return Column(children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Text("Student_name",
                style: TextStyle(
                    fontSize: 35,
                    color: Colors.yellow[900],
                    fontWeight: FontWeight.w500)),
            Text("Time_worked",
                style: TextStyle(
                    fontSize: 35,
                    color: Colors.yellow[900],
                    fontWeight: FontWeight.w500)),
          ],
        ),
        Expanded(
          child: ListView.builder(
              itemCount: content_tiles.length,
              itemBuilder: (BuildContext context, index) {
                return Facstudent(
                  student_name: content_tiles[index]["student_name"],
                  timeworked: content_tiles[index]["timeworked"],
                );
              }),
        ),
      ]);
    } else if (tileno == 4) {
      return Column(children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Text("Project_name",
                style: TextStyle(
                    fontSize: 35,
                    color: Colors.yellow[900],
                    fontWeight: FontWeight.w500)),
            Text("Number_of_students",
                style: TextStyle(
                    fontSize: 35,
                    color: Colors.yellow[900],
                    fontWeight: FontWeight.w500)),
            Text("Available Fund",
                style: TextStyle(
                    fontSize: 35,
                    color: Colors.yellow[900],
                    fontWeight: FontWeight.w500)),
          ],
        ),
        Expanded(
          child: ListView.builder(
              itemCount: content_tiles.length,
              itemBuilder: (BuildContext context, index) {
                return Facproject(
                  projectname: content_tiles[index]["project_name"],
                  no_of_students: content_tiles[index]["number_of_students"],
                  funds_available: content_tiles[index]["funds_available"],
                );
              }),
        ),
      ]);
    } else if (tileno == 5 || tileno == 7 || tileno == 8) {
      return Column(children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Text("Student_id",
                style: TextStyle(
                    fontSize: 35,
                    color: Colors.yellow[900],
                    fontWeight: FontWeight.w500)),
            Text("Project_name",
                style: TextStyle(
                    fontSize: 35,
                    color: Colors.yellow[900],
                    fontWeight: FontWeight.w500)),
            Text("Equipment_name",
                style: TextStyle(
                    fontSize: 35,
                    color: Colors.yellow[900],
                    fontWeight: FontWeight.w500)),
            Text(
              "Accept_func",
              style: TextStyle(color: Colors.white, fontSize: 35),
            ),
            Text(
              "Reject_func",
              style: TextStyle(color: Colors.white, fontSize: 35),
            )
          ],
        ),
        Expanded(
          child: ListView.builder(
              itemCount: content_tiles.length,
              itemBuilder: (BuildContext context, index) {
                return Staffrequest(
                  Student_name: content_tiles[index]["student_id"].toString(),
                  equipment_name: content_tiles[index]["equipment_name"],
                  project_name: content_tiles[index]["project_name"],
                  acceptfn: () {},
                  rejectfn: () {},
                );
              }),
        ),
      ]);
    } else if (tileno == 6 ||
        (tileno == 0 && widget.profile_role == "lab_staff")) {
      return Column(children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(
              width: 30,
            ),
            Text("Equipment_name",
                style: TextStyle(
                    fontSize: 35,
                    color: Colors.yellow[900],
                    fontWeight: FontWeight.w500)),
            SizedBox(
              width: 60,
            ),
            Text("Condition",
                style: TextStyle(
                    fontSize: 35,
                    color: Colors.yellow[900],
                    fontWeight: FontWeight.w500)),
          ],
        ),
        Expanded(
          child: ListView.builder(
              itemCount: content_tiles.length,
              itemBuilder: (BuildContext context, index) {
                return Labsequip(
                  equipment_name: content_tiles[index]["equipment_name"],
                  condition: content_tiles[index]["condition"],
                );
              }),
        ),
      ]);
    } else {
      return Column();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Button(
                    Buttonname: "BACK",
                    onpressed: () {
                      Navigator.of(context).pop();
                    }),
                Spacer(),
                Button(Buttonname: widget.user_name, onpressed: () {}),
                SizedBox(
                  width: 20,
                ),
                Button(Buttonname: widget.profile_role, onpressed: () {})
              ],
            ),
            SizedBox(
              height: 40,
            ),
            Text(
              "PROFILE",
              style: TextStyle(
                  color: Colors.yellow[900],
                  fontWeight: FontWeight.bold,
                  fontSize: 60),
            ),
            SizedBox(
              height: 30,
            ),
            if (widget.profile_role == "student")
              Row(
                children: [
                  Hovertext(
                    name: "History",
                    reqfn: (value) => reqfn(1),
                  ),
                  SizedBox(
                    width: 30,
                  ),
                  Hovertext(
                    name: "Projects",
                    reqfn: (value) => reqfn(2),
                  )
                ],
              ),
            if (widget.profile_role == "faculty")
              Row(
                children: [
                  Hovertext(
                    name: "Students",
                    reqfn: (value) => reqfn(3),
                  ),
                  SizedBox(
                    width: 40,
                  ),
                  Hovertext(
                    name: "Projects",
                    reqfn: (value) => reqfn(4),
                  ),
                  SizedBox(
                    width: 40,
                  ),
                  Hovertext(name: "FA_Requests", reqfn: (value) => reqfn(5)),
                  SizedBox(
                    width: 50,
                  ),
                  Hovertext(
                      name: "Supervisor_Requests", reqfn: (value) => reqfn(8)),
                  Spacer(),
                  if (tileno == 3)
                    Button(Buttonname: "ADD STUDENT", onpressed: () {})
                  else if (tileno == 4)
                    Button(Buttonname: "ADD PROJECT", onpressed: () {})
                ],
              ),
            if (widget.profile_role == "lab_staff")
              Row(
                children: [
                  Hovertext(name: "Equipments", reqfn: (value) => reqfn(6)),
                  SizedBox(
                    width: 30,
                  ),
                  Hovertext(name: "Requests", reqfn: (value) => reqfn(7)),
                  Spacer(),
                  if (tileno == 6)
                    Button(Buttonname: "ADD EQUIPMENT", onpressed: () {})
                ],
              ),
            SizedBox(
              height: 20,
            ),
            Divider(
              height: 2.0,
              color: Colors.black,
            ),
            SizedBox(
              height: 50,
            ),
            Expanded(child: buildcontent())
          ],
        ),
      ),
    );
  }
}
