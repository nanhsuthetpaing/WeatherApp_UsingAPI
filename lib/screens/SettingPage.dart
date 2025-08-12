import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingPage extends StatefulWidget {
  final String title;
  const SettingPage({super.key, required this.title});

  @override
  State<StatefulWidget> createState() => SettingPageState();
}

class SettingPageState extends State<SettingPage> {
  String nameText = "User";
  bool isDarkMode = false;

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadSetting();
  }

  Future<void> saveSetting() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString("email", emailController.text);
    await prefs.setString("password", passwordController.text);
    await prefs.setBool("darkMode", isDarkMode);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Settings Saved")),
    );
  }

  Future<void> loadSetting() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      nameText = prefs.getString("fullName") ?? "User";
      emailController.text = prefs.getString("email") ?? "";
      passwordController.text = prefs.getString("password") ?? "";
      isDarkMode = prefs.getBool("darkMode") ?? false;
    });
  }

  Future<void> clearSetting() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove("email");
    await prefs.remove("password");
    await prefs.remove("darkMode");

    setState(() {
      emailController.clear();
      passwordController.clear();
      isDarkMode = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Settings Cleared")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(30, 20, 30, 20),
        children: [
          ListTile(
            leading: CircleAvatar(child: Icon(Icons.person)),
            title: Text(nameText, style: TextStyle(fontSize: 18)),
          ),
          SizedBox(height: 20),
          TextField(
            controller: emailController,
            decoration: InputDecoration(
              labelText: "Set Email",
              prefixIcon: Icon(Icons.email),
            ),
          ),

          SizedBox(height: 20),
          TextField(
            controller: passwordController,
            decoration: InputDecoration(
              labelText: "Set Password",
              prefixIcon: Icon(Icons.lock),
            ),
            obscureText: true,
          ),

          SizedBox(height: 20),
          SwitchListTile(
            title: Text("Dark Mode"),
            value: isDarkMode,
            onChanged: (bool value) {
              setState(() {
                isDarkMode = value;
              });
            },
            secondary: Icon(Icons.dark_mode),
          ),

          SizedBox(height: 30),
          ElevatedButton(
            onPressed: saveSetting,
            child: Text("Save Settings"),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: clearSetting,
            child: Text("Clear Settings"),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
          ),
        ],
      ),
    );
  }
}
