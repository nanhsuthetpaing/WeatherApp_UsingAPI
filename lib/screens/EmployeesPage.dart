import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:assignment12/common/Employee.dart';
import 'package:assignment12/screens/EmployeeProfilePage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:assignment12/screens/AppDrawer.dart';

class EmployeesPage extends StatefulWidget {
  final String title;
  const EmployeesPage({super.key, required this.title});

  @override
  State<StatefulWidget> createState() {
    return _EmployeesPageState();
  }
}

class _EmployeesPageState extends State<EmployeesPage> {
  Map<String, dynamic> employees = {};
  String fullName = "User";

  Future<void> getData() async {
    final String jsonString =
    await rootBundle.loadString('assets/data/employees.json');
    setState(() {
      employees = json.decode(jsonString);
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getData();
    loadUserName();
  }

  Future<void> loadUserName() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      fullName = prefs.getString('fullName') ?? "User";
    });
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      drawer: AppDrawer(fullName: fullName),
      body: ListView.builder(
        itemCount: employees.length,
        itemBuilder: (context, index) {
          String key = employees.keys.elementAt(index);
          var employee = employees[key];

          return Card(
            margin: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5),
            ),
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    width: 150,
                    height: 150,
                    child: Image.asset(
                      "assets/images/$key.jpg",
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                employee['name'],
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              SizedBox(height: 5),
                              Text(
                                employee['position'],
                                style: TextStyle(fontSize: 14),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: Icon(Icons.arrow_forward_ios, size: 18),
                          onPressed: () {
                            Employee emp = Employee.fromJson(key, employee);
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => EmployeeProfilePage(
                                  title: "Employee Profile",
                                  objEmp: emp,
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
