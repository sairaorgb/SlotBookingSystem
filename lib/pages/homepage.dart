// ignore_for_file: prefer_const_constructors, sort_child_properties_last, prefer_const_literals_to_create_immutables, sized_box_for_whitespace, non_constant_identifier_names, avoid_print, use_build_context_synchronously, curly_braces_in_flow_control_structures

import "dart:convert";
import "package:dbms_cif/pages/profile.dart";
import "package:dbms_cif/pages/profilek.dart";
import "package:dbms_cif/util/login.dart";
import "package:dbms_cif/util/button.dart";
import "package:dbms_cif/util/requests.dart";
import "package:dbms_cif/util/signup.dart";
import "package:flutter/material.dart";
import "package:http/http.dart" as http;

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  // ignore: override_on_non_overriding_member
  bool loggedin = false;
  bool isstaff = false;
  bool isstudent = false;
  late Map<String, dynamic> resp_pstlog = {
    "name": "user",
    "email": "email.iitpkd.ac.in",
    "role": "None"
  };

  late Map<String, dynamic> res = {};

  List<Map<String, dynamic>> requests = [];

  final email_name = TextEditingController();
  final password = TextEditingController();
  final first_name = TextEditingController();
  final last_name = TextEditingController();
  final email_id = TextEditingController();
  final password_snp = TextEditingController();
  final roll_no = TextEditingController();
  final confpassword = TextEditingController();

  Future<String> authenticate(Map<String, dynamic> credentials) async {
    final response = await http.post(
      Uri.parse("http://10.32.6.118:8000/api/login/"),
      headers: {'Content-type': 'application/json'},
      body: json.encode(credentials),
    );
    // print(response.body);
    return response.body;
    // if (response.statusCode == 200) {
    //   // Check for success (Status code 201 means "Created")
    //   return (response.body);
    // } else if (response.statusCode == 400) {
    //   return (response.body);
    // } else {
    //   throw Exception('Failed to create post.');
    // }
  }

  Future<String> getid(Map<String, dynamic> credentials) async {
    final response = await http.post(
      Uri.parse("http://10.32.6.118:8000/api/whoami/"),
      headers: {'Content-type': 'application/json'},
      body: json.encode(credentials),
    );
    if (response.statusCode == 200) {
      // Check for success (Status code 201 means "Created")
      return (response.body);
    } else {
      throw Exception('Failed to create post.');
    }
  }

  Map<String, dynamic> registeruser(Map<String, dynamic> credentials) {
    return {"status": 200, "name": "user_name", "role": "faculty"};
  }

  void onsignup() {
    //function for adding credentials into database
    bool signedup = false;
    if (password_snp.text == confpassword.text) {
      signedup = true;
      resp_pstlog = ({
        "first_name": first_name.text,
        "last_name": last_name.text,
        "email_id": email_id.text,
        "loggedin": true,
        "role": "faculty",
      });
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        backgroundColor: Colors.white,
        content: Text(
          "REGISTERED SUCCESFULLY",
          style: TextStyle(
              fontSize: 20, color: Colors.black, fontWeight: FontWeight.bold),
        ),
        duration: Duration(seconds: 2),
      ));
    } else {
      resp_pstlog = {};
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        backgroundColor: Colors.white,
        content: Text(
          "CONFIRMATION PASSWORD IS INCORRECT",
          style: TextStyle(
              fontSize: 20, color: Colors.black, fontWeight: FontWeight.bold),
        ),
        duration: Duration(seconds: 2),
      ));
    }

    if (resp_pstlog["role"] == "faculty") isstaff = true;
    Navigator.pop(context);
    first_name.clear();
    last_name.clear();
    email_id.clear();
    password_snp.clear();
    confpassword.clear();
    if (signedup) {
      setState(() {
        loggedin = true;
      });
    }
  }

  void onlogin() async {
    try {
      final jsonstring = await authenticate(
          {"email": email_name.text, "password": password.text});
      resp_pstlog = jsonDecode(jsonstring);
      final jsonstring1 = await getid(
          {"name": resp_pstlog["name"], "role": resp_pstlog["role"]});
      var jsondecoded = jsonDecode(jsonstring1);
      resp_pstlog = jsondecoded;
      print(resp_pstlog);
    } catch (error) {}

    if (resp_pstlog["status"] == 200)
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        backgroundColor: Colors.white,
        content: Text(
          "LOGIN VERIFIED",
          style: TextStyle(
              fontSize: 20, color: Colors.black, fontWeight: FontWeight.bold),
        ),
        duration: Duration(seconds: 2),
      ));
    else if (resp_pstlog["status"] == 400)
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        backgroundColor: Colors.white,
        content: Text(
          "BAD CREDENTIALS",
          style: TextStyle(
              fontSize: 20, color: Colors.black, fontWeight: FontWeight.bold),
        ),
        duration: Duration(seconds: 2),
      ));
    if (resp_pstlog["status"] == 200) {
      if (resp_pstlog["role"] == "faculty") {
        isstaff = true;
      }
    }
    Navigator.pop(context);
    email_name.clear();
    password.clear();
    if (resp_pstlog["status"] == 200) {
      setState(() {
        loggedin = true;
      });
    }
  }

  void logout() {
    setState(() {
      loggedin = false;
      isstaff = false;
      resp_pstlog = {};
    });
  }

  Future<String> futgetrequest(String facemail) async {
    final response = await http.post(
      Uri.parse("http://10.32.6.118:8000/api/supervisor/request/"),
      headers: {'Content-type': 'application/json'},
      body: json.encode(facemail),
    );
    if (response.statusCode == 200) {
      return response.body;
    } else {
      throw Exception('Failed to create post.');
    }
  }

  void getrequest(String email) async {
    try {
      setState(() async {
        final jsonstring = await futgetrequest(email);
        requests = jsonstring as List<Map<String, dynamic>>;
      });
    } catch (error) {}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            child: Image.asset(
              '/home/sabar/personal/flutter/dbms_cif/lib/images/entrance.jpg',
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
          ),
          Column(
            children: [
              Row(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    height: MediaQuery.of(context).size.height * 0.2,
                    width: MediaQuery.of(context).size.width * 0.11,
                    child: Image.asset(
                      '/home/sabar/personal/flutter/dbms_cif/lib/images/logo2.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // SizedBox(
                      //   height: MediaQuery.of(context).size.width * 0.01,
                      // ),
                      Row(
                        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            "CENTRAL INSTRUMENTATION FACILITY",
                            style: TextStyle(
                                fontSize:
                                    MediaQuery.of(context).size.width * 0.02,
                                color: Colors.yellow[900],
                                fontWeight: FontWeight.bold),
                          ),
                          // SizedBox(
                          //   width: MediaQuery.of(context).size.width * 0.15,
                          // ),
                          !loggedin
                              ? Row(
                                  children: [
                                    SizedBox(
                                      width: 700,
                                    ),
                                    Button(
                                      Buttonname: "LOGIN",
                                      onpressed: () {
                                        showDialog(
                                          context: context,
                                          builder: (context) {
                                            return Login(
                                              email_name: email_name,
                                              password: password,
                                              onlogin: onlogin,
                                            );
                                          },
                                        );
                                      },
                                    ),
                                    SizedBox(
                                      width: 20,
                                    ),
                                    Button(
                                        Buttonname: "SIGN UP",
                                        onpressed: () {
                                          showDialog(
                                            context: context,
                                            builder: (context) {
                                              return Signup(
                                                email_id: email_id,
                                                first_name: first_name,
                                                last_name: last_name,
                                                password: password_snp,
                                                confpassword: confpassword,
                                                signup: onsignup,
                                                roll_no: roll_no,
                                              );
                                            },
                                          );
                                        })
                                  ],
                                )
                              : Row(
                                  children: [
                                    SizedBox(
                                      width: 500,
                                    ),
                                    Button(
                                      Buttonname: resp_pstlog["first_name"] +
                                          resp_pstlog["last_name"],
                                      onpressed: () {},
                                    ),
                                    SizedBox(
                                      width: 40,
                                    ),
                                    Button(
                                        Buttonname: "LOG OUT",
                                        onpressed: () {
                                          logout();
                                        })
                                  ],
                                ),
                        ],
                      ),
                      Text(
                        "REQUEST PORTAL",
                        style: TextStyle(
                            fontSize: MediaQuery.of(context).size.width * 0.015,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey[700]),
                      ),
                      Container(
                        height: MediaQuery.of(context).size.width * 0.03,
                        width: MediaQuery.of(context).size.width * 0.89,
                        color: Colors.grey.withOpacity(0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            GestureDetector(
                                onTap: () {},
                                child: Text(
                                  "HOME",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize:
                                          MediaQuery.of(context).size.height *
                                              0.025),
                                )),
                            SizedBox(
                              width: 100,
                            ),
                            GestureDetector(
                                onTap: () =>
                                    Navigator.pushNamed(context, '/aboutus'),
                                child: Text(
                                  "ABOUT US",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize:
                                          MediaQuery.of(context).size.height *
                                              0.025),
                                )),
                            SizedBox(
                              width: 100,
                            ),
                            GestureDetector(
                                onTap: () =>
                                    Navigator.pushNamed(context, '/equipments'),
                                child: Text(
                                  "EQUIPMENTS",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize:
                                          MediaQuery.of(context).size.height *
                                              0.025),
                                )),
                            SizedBox(
                              width: 100,
                            ),
                            GestureDetector(
                                onTap: () => Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => Profilek(
                                                profile_role:
                                                    resp_pstlog["role"],
                                                user_name: resp_pstlog[
                                                        "first_name"] +
                                                    " " +
                                                    resp_pstlog["last_name"],
                                                user_id: resp_pstlog["id"],
                                                user_email:
                                                    resp_pstlog["email"],
                                              )),
                                    ),
                                child: Text(
                                  "PROFILE",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize:
                                          MediaQuery.of(context).size.height *
                                              0.025),
                                )),
                            SizedBox(
                              width: 30,
                            ),
                            if (isstaff)
                              Row(
                                children: [
                                  SizedBox(
                                    width: 80,
                                  ),
                                  GestureDetector(
                                      onTap: () {
                                        Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) => Request(
                                                      email:
                                                          resp_pstlog["email"],
                                                      requests: requests,
                                                    )));
                                      },
                                      child: Text(
                                        "REQUESTS",
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.025),
                                      )),
                                ],
                              ),
                          ],
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
