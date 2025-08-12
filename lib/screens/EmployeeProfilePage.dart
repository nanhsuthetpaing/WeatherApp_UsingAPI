import 'package:flutter/material.dart';
import 'package:assignment12/common/Employee.dart';

class EmployeeProfilePage extends StatefulWidget {
  final String title;
  final Employee objEmp;

  const EmployeeProfilePage({
    super.key,
    required this.title,
    required this.objEmp,
  });

  @override
  State<StatefulWidget> createState() {
    return _EmployeeProfilePageState();
  }
}

class _EmployeeProfilePageState extends State<EmployeeProfilePage> {
  String name = "";
  String position = "";
  String secretary = "";
  String phone = "";
  String fax = "";
  String email = "";
  String imagePath = "";

  @override
  Widget build(BuildContext context) {
    name = widget.objEmp.name;
    position = widget.objEmp.position;
    secretary = widget.objEmp.secretary;
    phone = widget.objEmp.phone;
    fax = widget.objEmp.fax;
    email = widget.objEmp.email;
    imagePath = widget.objEmp.imagePath;

    return Scaffold(
      appBar: AppBar(
        title: Text("Employees profile"),
      ),
      body: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue.shade100, Colors.pink.shade100],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(imagePath, height: 200),
            SizedBox(height: 20),
            Text(
              name,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
            ),
            Text(position, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
            SizedBox(height: 20),
            infoRow(Icons.person, "Secretary : $secretary"),
            infoRow(Icons.email, "Email : $email"),
            infoRow(Icons.phone, "Phone : $phone"),
            infoRow(Icons.print, "Fax : $fax"),
          ],
        ),
      ),
    );
  }

  Widget infoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20),
          SizedBox(width: 10),
          Expanded(child: Text(text, style: TextStyle(fontSize: 16))),
        ],
      ),
    );
  }
}
