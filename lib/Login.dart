import 'package:assignment/Calendar.dart';
import 'package:assignment/Datastore.dart';
import 'package:assignment/Signup.dart';
import 'package:flutter/material.dart';

TextEditingController usernameController = TextEditingController();
TextEditingController passwordController = TextEditingController();

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String errMsg = "";
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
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
          //Use a font suitable for android
          ElevatedButton(
            onPressed: () {
              if (getPass(usernameController.text) != passwordController.text) {
                setState(() {
                  errMsg = "Invalid username or password";
                });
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
            child: Text("Login"),
          ),
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(builder: (context) => const Signup()),
              );
            },
            child: Text("Don't Have an account? Sign up!"),
          ),
          Text(errMsg),
        ],
      ),
    );
  }
}

void login(String username, String password) {
  if (getPass(username) == password) {
    //Go to the calendar page
  }
  //Alert user of the wrong password
}


//Put all the text labels, text boxes, buttons, e.t.c in the assets folder