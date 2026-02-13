import 'package:assignment/Datastore.dart';
import 'package:flutter/material.dart';

TextEditingController passwordController = TextEditingController();
TextEditingController imageLinkController = TextEditingController();

class SettingsPage extends StatefulWidget {
  final String username;
  const SettingsPage({super.key, required this.username});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Container(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Image Link: "),
                  SizedBox(
                    width: MediaQuery.of(context).size.width / 5,
                    height: 50,
                    child: TextFormField(
                      controller: imageLinkController,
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
                  changePassword(widget.username, passwordController.text);
                  changeProfilePicture(
                    widget.username,
                    imageLinkController.text,
                  );
                  Navigator.pop(context);
                },
                child: Text("Save"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
