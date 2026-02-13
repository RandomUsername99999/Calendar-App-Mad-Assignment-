import 'package:assignment/Calendar.dart';
import 'package:assignment/datastore.dart';
import 'package:flutter/material.dart';

TextEditingController usernameController = TextEditingController();
TextEditingController passwordController = TextEditingController();

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  String errorMsg = "";
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Sign Up"),
          Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Username: "),
              SizedBox(
                width: MediaQuery.of(context).size.width / 5,
                height: 50,
                child: TextFormField(
                  controller: usernameController,
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
          Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Password: "),
              SizedBox(
                width: MediaQuery.of(context).size.width / 5,
                height: 50,
                child: TextFormField(
                  controller: passwordController,
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                errorMsg = "";
              });
              if (usernameController.text == "") {
                setState(() {
                  errorMsg = "Enter a username";
                });
                return;
              }
              if (getPass(usernameController.text) != null) {
                setState(() {
                  errorMsg = "Username is already taken";
                });
                return;
              }
              for (var i = 0; i < usernameController.text.length; i++) {
                if (usernameController.text[i] == " ") {
                  setState(() {
                    errorMsg = "Username can't have spaces";
                  });
                  return;
                }
              }
              if (passwordController.text.length < 8) {
                errorMsg = "Enter a password with atleast 8 characters";
                return;
              }
              Navigator.pushReplacement(
                context,
                MaterialPageRoute<void>(
                  builder: (context) =>
                      Calendar(username: usernameController.text),
                ),
              );
            },
            child: Text("Sign Up"),
          ),
          Text(errorMsg),
        ],
      ),
    );
  }
}
