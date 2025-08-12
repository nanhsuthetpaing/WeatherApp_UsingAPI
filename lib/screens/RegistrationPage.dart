import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RegistrationPage extends StatefulWidget {
  final String title;
  const RegistrationPage({super.key, required this.title});

  @override
  State<StatefulWidget> createState() {
    return _RegistrationPageState();
  }
}

class _RegistrationPageState extends State<RegistrationPage> {
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  void _registerUser() async {
    String fullName = fullNameController.text;
    String email = emailController.text;
    String password = passwordController.text;
    String confirmPassword = confirmPasswordController.text;

    if (fullName.isEmpty || email.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
      showAlertDialog("Error", "All fields are required!");
      return;
    }

    if (password != confirmPassword) {
      showAlertDialog("Error", "Passwords do not match!");
      return;
    }

    bool? confirm = await showConfirmationDialog();

    if (confirm == true) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString("fullName", fullName);
      await prefs.setString("email", email);
      await prefs.setString("password", password);

      Navigator.pushReplacementNamed(context, '/employees');
    } else {
      fullNameController.clear();
      emailController.clear();
      passwordController.clear();
      confirmPasswordController.clear();
      phoneController.clear();

      Navigator.pushReplacementNamed(context, '/');
    }
  }

  Future<void> showAlertDialog(String title, String message) async {
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: <Widget>[
          TextButton(child: Text("OK"), onPressed: () => Navigator.of(context).pop())
        ],
      ),
    );
  }

  Future<bool?> showConfirmationDialog() {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Confirm Registration"),
        content: Text("Do you want to save your registration info?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text("No"),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text("Yes"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            "Rangsit University",
            style: TextStyle(fontSize: 25.0),
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFADD8E6), Color(0xFFD8BFD8)],
          ),
        ),
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height,
            ),
            child: IntrinsicHeight(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: <Widget>[
                  SizedBox(height: 50.0),
                  Image.asset(
                    'assets/images/RSU_Logo.png',
                    width: 100.0,
                    height: 150.0,
                    fit: BoxFit.cover,
                  ),
                  SizedBox(height: 20.0),
                  Text(
                    "REGISTRATION",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 20.0,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 10),
                  _buildTextField(fullNameController, "Full name :", Icons.person),
                  _buildTextField(emailController, "E-mail :", Icons.email, inputType: TextInputType.emailAddress),
                  _buildTextField(passwordController, "Password :", Icons.lock, isPassword: true),
                  _buildTextField(confirmPasswordController, "Confirm password :", Icons.lock, isPassword: true),
                  _buildTextField(phoneController, "Mobile phone no :", Icons.phone, inputType: TextInputType.phone),
                  SizedBox(height: 40),
                  ElevatedButton(
                    onPressed: _registerUser,
                    child: Text("Register"),
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
      TextEditingController controller,
      String label,
      IconData icon, {
        bool isPassword = false,
        TextInputType inputType = TextInputType.text,
      }) {
    return Container(
      margin: EdgeInsets.fromLTRB(30, 20, 30, 0),
      child: TextField(
        controller: controller,
        obscureText: isPassword,
        keyboardType: inputType,
        decoration: InputDecoration(
          labelText: label,
          icon: Icon(icon),
        ),
      ),
    );
  }
}
