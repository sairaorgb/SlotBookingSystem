// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, non_constant_identifier_names, prefer_typing_uninitialized_variables

import "dart:convert";

import "package:dbms_cif/prof_features/facproject.dart";
import "package:dbms_cif/prof_features/facstudent.dart";
import "package:dbms_cif/prof_features/labsequip.dart";
import "package:dbms_cif/prof_features/request.dart";
import "package:dbms_cif/prof_features/studhistory.dart";
import "package:dbms_cif/prof_features/studproject.dart";
import "package:dbms_cif/util/button.dart";
import "package:dbms_cif/util/hovertext.dart";
import "package:flutter/material.dart";
import "package:http/http.dart" as http;

class Profile extends StatefulWidget {
  final profile_role;
  final user_name;
  final user_id;
  final email;

  Profile(
      {super.key,
      required this.profile_role,
      required this.user_name,
      required this.user_id,
      required this.email});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  int tileno = 0;

  List<Map<String, dynamic>> tiles = [];

  List<Map<String, dynamic>> studhis = [
    {
      "equipname": "equipment",
      "statusCode": "pending",
      "date": "20-06-2024",
      "from_time": "13:00",
      "to_time": "14:00"
    }
  ];
  List<Map<String, dynamic>> studproj = [
    {
      "project_name": "project",
      "faculty_incharge": "faculty",
      "number_of_hours": "6"
    }
  ];
  // List<Map<String, dynamic>> tiless = [
  //   {"student_name": "student", "timeworked": "6"}
  // ];
  List<Map<String, dynamic>> facprojects = [
    {
      "project_name": "project",
      "number_of_students": "6",
      "funds_available": "25,000"
    }
  ];
  List<Map<String, dynamic>>? supreq;
  // ];
  List<Map<String, dynamic>> labseqp = [
    {"equipment_name": "student", "condition": "good"}
  ];
  List<Map<String, dynamic>> labreq = [
    {
      "student_name": "student",
      "project_name": "project",
      "equipment_name": "equipment"
    }
  ];
  @override
  void initstate() {
    super.initState();
  }

  Future<String> futstudhis(int student_id) async {
    final response = await http.post(
      Uri.parse("http://10.32.6.118:8000/api/profile/history/"),
      headers: {'Content-type': 'application/json'},
      body: json.encode(student_id),
    );
    if (response.statusCode == 200) {
      return response.body;
    } else {
      throw Exception('Failed to create post.');
    }
  }

  Future<void> get1() async {
    try {
      var jsonstring = await futstudhis(widget.user_id);
      tiles = jsonDecode(jsonstring);
    } catch (error) {}
  }

  Future<String> futstudproject(int student_id) async {
    final response = await http.post(
      Uri.parse("http://10.32.6.118:8000/api/profile/student_details/"),
      headers: {'Content-type': 'application/json'},
      body: json.encode(student_id),
    );
    if (response.statusCode == 200) {
      return response.body;
    } else {
      throw Exception('Failed to create post.');
    }
  }

  Future<void> get2() async {
    try {
      var jsonstring = await futstudproject(widget.user_id);
      tiles = jsonDecode(jsonstring);
    } catch (error) {}
  }

  Future<String> futfacstudents(String email) async {
    final response = await http.post(
      Uri.parse("http://10.32.6.118:8000/api/faculty_incharge/students/"),
      headers: {'Content-type': 'application/json'},
      body: json.encode(email),
    );
    if (response.statusCode == 200) {
      return response.body;
    } else {
      throw Exception('Failed to create post.');
    }
  }

  Future<void> get3() async {
    try {
      var jsonstring = await futfacstudents(widget.email);
      tiles = jsonDecode(jsonstring);
    } catch (error) {}
  }

  Future<String> futfacprojects(String email) async {
    final response = await http.post(
      Uri.parse("http://10.32.6.118:8000/api/faculty_incharge/projects/"),
      headers: {'Content-type': 'application/json'},
      body: json.encode(email),
    );
    if (response.statusCode == 200) {
      return response.body;
    } else {
      throw Exception('Failed to create post.');
    }
  }

  Future<void> get4() async {
    try {
      var jsonstring = await futfacprojects(widget.email);
      tiles = jsonDecode(jsonstring);
    } catch (error) {}
  }

  Future<String> futfacrequests(String email) async {
    final response = await http.post(
      Uri.parse("http://10.32.6.118:8000/api/faculty_incharge/request/"),
      headers: {'Content-type': 'application/json'},
      body: json.encode(email),
    );
    if (response.statusCode == 200) {
      return response.body;
    } else {
      throw Exception('Failed to create post.');
    }
  }

  Future<void> get5() async {
    try {
      var jsonstring = await futfacrequests(widget.email);
      tiles = jsonDecode(jsonstring);
      print(tiles);
    } catch (error) {}
  }

  Future<String> gptfutsuprequests(String email) async {
    // Create a map with the email key
    final Map<String, dynamic> requestData = {'email': email};

    var response = await http.post(
      Uri.parse("http://10.32.6.118:8000/api/supervisor/request/"),
      headers: {'Content-type': 'application/json'},
      body: json.encode(requestData), // Use the map here
    );

    return response.body;
  }
  // Future<String> futsuprequests(String email) async {
  //   var response = await http.post(
  //     Uri.parse("http://10.32.6.118:8000/api/supervisor/request/"),
  //     headers: {'Content-type': 'application/json'},
  //     body: json.encode(email),
  //   );
  //   print(email);
  //   if (response.statusCode == 200) {
  //   Map<String, dynamic> jsonData = jsonDecode(response.body);

  //   // Now access using keys of the map:
  //   print(jsonData['someKey']); // Example access

  //   print(response.body);
  //   return response.body;
  // }

  Future<void> get8() async {
    try {
      var jsonstring = await gptfutsuprequests(widget.email);
      setState(() {
        supreq = jsonDecode(jsonstring);
        print(supreq);
      });

      // print(jsonDecode(jsonstring));
      // supreq = jsonDecode(jsonstring);
    } catch (error) {}
  }

  Future<String> futlabsequip(String email) async {
    final response = await http.post(
      Uri.parse("http://10.32.6.118:8000/api/lab_incharge/equipment/"),
      headers: {'Content-type': 'application/json'},
      body: json.encode(email),
    );
    if (response.statusCode == 200) {
      return response.body;
    } else {
      throw Exception('Failed to create post.');
    }
  }

  Future<void> get6() async {
    try {
      var jsonstring = await futlabsequip(widget.email);
      tiles = jsonDecode(jsonstring);
    } catch (error) {}
  }

  Future<String> futlabsrequests(String email) async {
    final response = await http.post(
      Uri.parse("http://10.32.6.118:8000/api/lab_incharge/request/"),
      headers: {'Content-type': 'application/json'},
      body: json.encode(email),
    );
    if (response.statusCode == 200) {
      return response.body;
    } else {
      throw Exception('Failed to create post.');
    }
  }

  Future<void> get7() async {
    try {
      var jsonstring = await futlabsrequests(widget.email);
      tiles = jsonDecode(jsonstring);
    } catch (error) {}
  }

  void reqfn1() {
    setState(() {
      get1();
      tileno = 1;
      // tiles = get1);
    });
  }

  void reqfn2() {
    setState(() {
      get2();
      tileno = 2;
    });
  }

  void reqfn3() {
    setState(() {
      get3();
      tileno = 3;
    });
  }

  void reqfn4() {
    setState(() {
      get4();
      tileno = 4;
    });
  }

  void reqfn5() {
    get5();
    setState(() {
      tileno = 5;
    });
  }

  void reqfn6() {
    setState(() {
      get6();
      tileno = 6;
    });
  }

  void reqfn7() {
    setState(() {
      get7();
      tileno = 7;
    });
  }

  void reqfn8() {
    setState(() {
      get8();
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
              itemCount: studhis.length,
              itemBuilder: (BuildContext context, index) {
                return Historytile(
                  equipname: studhis[index]["equipment_name"],
                  status: studhis[index]["request_status"],
                  from_time: studhis[index]["from_time"],
                  to_time: studhis[index]["to_time"],
                  date: studhis[index]["date"],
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
            // Text("Faculty_incharge",
            //     style: TextStyle(
            //         fontSize: 35,
            //         color: Colors.yellow[900],
            //         fontWeight: FontWeight.w500)),
            Text("Hours_worked",
                style: TextStyle(
                    fontSize: 35,
                    color: Colors.yellow[900],
                    fontWeight: FontWeight.w500)),
          ],
        ),
        Expanded(
          child: ListView.builder(
              itemCount: studproj.length,
              itemBuilder: (BuildContext context, index) {
                return Studproject(
                  projectname: studproj[index]["project_name"],
                  no_of_hours: studproj[index]["total_hours"],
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
              itemCount: tiles.length,
              itemBuilder: (BuildContext context, index) {
                return Facstudent(
                  student_name: tiles[index]["student_name"],
                  timeworked: tiles[index]["timeworked"],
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
              itemCount: facprojects.length,
              itemBuilder: (BuildContext context, index) {
                return Facproject(
                  projectname: facprojects[index]["project_name"],
                  no_of_students: facprojects[index]["number_of_students"],
                  funds_available: facprojects[index]["funds_available"],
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
              itemCount: labreq.length,
              itemBuilder: (BuildContext context, index) {
                return Staffrequest(
                  Student_name: labreq[index]["student_id"].toString(),
                  equipment_name: labreq[index]["equipment_name"],
                  project_name: labreq[index]["project_name"],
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
              itemCount: labseqp.length,
              itemBuilder: (BuildContext context, index) {
                return Labsequip(
                  equipment_name: labseqp[index]["equipment_name"],
                  condition: labseqp[index]["condition"],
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
        // body: Padding(
        // padding: const EdgeInsets.all(18.0),
        // child: Column(
        //   crossAxisAlignment: CrossAxisAlignment.start,
        //   children: [
        //     Row(
        //       children: [
        //       Button(
        //           Buttonname: "BACK",
        //           onpressed: () {
        //             Navigator.of(context).pop();
        //           }),
        //       Spacer(),
        //       Button(Buttonname: widget.user_name, onpressed: () {}),
        //       SizedBox(
        //         width: 20,
        //       ),
        //       Button(Buttonname: widget.profile_role, onpressed: () {})
        //     ],
        //   ),
        //   SizedBox(
        //     height: 40,
        //   ),
        //   Text(
        //     "PROFILE",
        //     style: TextStyle(
        //         color: Colors.yellow[900],
        //         fontWeight: FontWeight.bold,
        //         fontSize: 60),
        //   ),
        //   SizedBox(
        //     height: 30,
        //   ),
        //   if (widget.profile_role == "student")
        //     Row(
        //       children: [
        //         Hovertext(
        //           name: "History",
        //           reqfn: reqfn1,
        //         ),
        //         SizedBox(
        //           width: 30,
        //         ),
        //         Hovertext(
        //           name: "Projects",
        //           reqfn: reqfn2,
        //         )
        //       ],
        //     ),
        //   if (widget.profile_role == "faculty")
        //     Row(
        //       children: [
        //         Hovertext(
        //           name: "Students",
        //           reqfn: reqfn3,
        //         ),
        //         SizedBox(
        //           width: 40,
        //         ),
        //         Hovertext(
        //           name: "Projects",
        //           reqfn: reqfn4,
        //         ),
        //         SizedBox(
        //           width: 40,
        //         ),
        //         Hovertext(name: "FA_Requests", reqfn: reqfn5),
        //         SizedBox(
        //           width: 50,
        //         ),
        //         Hovertext(name: "Supervisor_Requests", reqfn: reqfn8),
        //         Spacer(),
        //         if (tileno == 3)
        //           Button(Buttonname: "ADD STUDENT", onpressed: () {})
        //         else if (tileno == 4)
        //           Button(Buttonname: "ADD PROJECT", onpressed: () {})
        //       ],
        //     ),
        //   if (widget.profile_role == "lab_staff")
        //     Row(
        //       children: [
        //         Hovertext(name: "Equipments", reqfn: reqfn6),
        //         SizedBox(
        //           width: 30,
        //         ),
        //         Hovertext(name: "Requests", reqfn: reqfn7),
        //         Spacer(),
        //         if (tileno == 6)
        //           Button(Buttonname: "ADD EQUIPMENT", onpressed: () {})
        //       ],
        // //     ),
        //   SizedBox(
        //     height: 20,
        //   ),
        //   Divider(
        //     height: 2.0,
        //     color: Colors.black,
        //   ),
        //   SizedBox(
        //     height: 50,
        //   ),
        //   Expanded(child: buildcontent())
        //   //   ],
        //   // ),
        // ),
        );
  }
}
