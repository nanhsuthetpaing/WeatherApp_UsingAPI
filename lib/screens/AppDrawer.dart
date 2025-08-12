import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  final String fullName;
  const AppDrawer({super.key, required this.fullName});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  "assets/images/RSU_Logo.png",
                  height: 80,
                ),
                SizedBox(height: 10),
                Text(
                  fullName,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          ListTile(
            leading: Icon(Icons.person),
            title: Text("Employees"),
            onTap: () {
              Navigator.pushNamed(context, "/employees");
            },
          ),
          ListTile(
            leading: Icon(Icons.cloud),
            title: Text("Weather"),
            onTap: () {
              Navigator.pushNamed(context, "/weather");
            },
          ),
          ListTile(
            leading: Icon(Icons.settings),
            title: Text("Settings"),
            onTap: () {
              Navigator.pushNamed(context, "/settings");
            },
          ),
          ListTile(
            leading: Icon(Icons.exit_to_app),
            title: Text("Exit"),
            onTap: () {
              showExitDialog(context);
            },
          ),
        ],
      ),
    );
  }
  void showExitDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Confirm Exit"),
        content: Text("Are you sure you want to exit the app?"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: Text("No"),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.pushNamed(context, "/Login");
            },
            child: Text("Yes"),
          ),
        ],
      ),
    );
  }
}
