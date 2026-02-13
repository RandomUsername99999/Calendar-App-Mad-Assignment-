import 'package:assignment/Datastore.dart';
import 'package:flutter/material.dart';

TextEditingController descriptionController = TextEditingController(
  text: "Random Task Description",
);

class TasksPage extends StatefulWidget {
  final String username;
  final String month;
  final int day;

  String get descriptionText => getTask(username, month, day);
  const TasksPage({
    super.key,
    required this.username,
    required this.month,
    required this.day,
  });
  @override
  State<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  @override
  void initState() {
    super.initState();
    // Set text here after page loads
    descriptionController.text = getTask(
      widget.username,
      widget.month,
      widget.day,
    );
  }

  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        alignment: Alignment.center,
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("Task Details for ${widget.month} ${widget.day}"),
            Text("Description: "),
            SizedBox(
              width: MediaQuery.of(context).size.width / 5,
              height: 50,
              child: TextFormField(
                controller: descriptionController,
                textAlign: TextAlign.center,
              ),
            ),
            ElevatedButton(
              onPressed: () {
                addTask(
                  widget.username,
                  widget.month,
                  widget.day,
                  descriptionController.text,
                );
                Navigator.pop(context);
              },
              child: Text("Save Task"),
            ),
            ElevatedButton(
              onPressed: () {
                removeTask(widget.username, widget.month, widget.day);
                Navigator.pop(context);
              },
              child: Text("Delete Task"),
            ),
          ],
        ),
      ),
    );
  }
}
