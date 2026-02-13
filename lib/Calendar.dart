import 'package:assignment/Datastore.dart';
import 'package:assignment/ProfilePage.dart';
import 'package:assignment/TasksPage.dart';
import 'package:flutter/material.dart';

var offset = 3;
var daysPerMonth = {
  'January': 31,
  'February': 28,
  'March': 31,
  'April': 30,
  'May': 31,
  'June': 30,
  'July': 31,
  'August': 31,
  'September': 30,
  'October': 31,
  'November': 30,
  'December': 31,
};

var monthsToInt = {
  'January': 1,
  'February': 2,
  'March': 3,
  'April': 4,
  'May': 5,
  'June': 6,
  'July': 7,
  'August': 8,
  'September': 9,
  'October': 10,
  'November': 11,
  'December': 12,
};

var currentMonth = "February";

class Calendar extends StatefulWidget {
  static String currentMonth = "February";
  final String username;
  const Calendar({super.key, required this.username});

  @override
  State<Calendar> createState() => _CalendarState();
}

class _CalendarState extends State<Calendar> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: MediaQuery.of(context).size.width / 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Calendar",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
                  textAlign: TextAlign.start,
                ),
                Text(
                  "Organize your tasks",
                  style: TextStyle(color: Colors.grey),
                  textAlign: TextAlign.start,
                ),
              ],
            ),
          ),
          CalendarFrame(currentMonth: currentMonth, username: widget.username),
          Container(
            color: Colors.white,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    Icon(Icons.calendar_month_outlined, color: Colors.blue),
                    Text("Calendar", style: TextStyle(color: Colors.blue)),
                  ],
                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (context) => ProfilePage(
                          username: widget.username,
                          profileUser: widget.username,
                        ),
                      ),
                    );
                  },
                  child: Column(
                    children: [
                      Icon(Icons.person_outline, color: Colors.black),
                      Text("Profile", style: TextStyle(color: Colors.black)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class Label extends StatefulWidget {
  final String text;
  final String username;
  const Label({super.key, required this.text, required this.username});

  @override
  State<Label> createState() => _LabelState();
}

class _LabelState extends State<Label> {
  @override
  Widget build(BuildContext context) {
    return Text(
      widget.text,
      style: TextStyle(
        height: 55,
        fontSize: 40,
        color: const Color.fromARGB(255, 0, 0, 0),
      ),
    );
  }
}

class Frame extends StatefulWidget {
  final int month;
  final int day;
  final String username;
  const Frame({
    super.key,
    required this.month,
    required this.day,
    required this.username,
  });

  @override
  State<Frame> createState() => _FrameState();
}

class _FrameState extends State<Frame> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width / 1.1 / 7,
      child: TextButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (context) => TasksPage(
                username: widget.username,
                month: Calendar.currentMonth,
                day: widget.day,
              ),
            ),
          );
        },
        child: Text(
          widget.day.toString(),
          textAlign: TextAlign.center,
          style: TextStyle(
            color: const Color.fromARGB(255, 0, 0, 0),
            height: 5,
          ),
        ),
        style: TextButton.styleFrom(
          backgroundColor:
              getTask(widget.username, Calendar.currentMonth, widget.day) == ""
              ? Colors.white
              : const Color.fromARGB(255, 229, 254, 236),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }
}

// ignore: must_be_immutable
class CalendarFrame extends StatefulWidget {
  String currentMonth;
  final String username;
  CalendarFrame({
    super.key,
    required this.currentMonth,
    required this.username,
  });

  @override
  State<CalendarFrame> createState() => _CalendarFrameState();
}

class _CalendarFrameState extends State<CalendarFrame> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width / 1.1,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton(
                onPressed: () {
                  setState(() {
                    if (widget.currentMonth == "January") {
                      Calendar.currentMonth = "December";
                      offset = 1;
                    } else {
                      Calendar.currentMonth = monthsToInt.keys.elementAt(
                        monthsToInt[widget.currentMonth]! - 2,
                      );
                    }
                    widget.currentMonth = Calendar.currentMonth;
                    ChangeCalendarMonth(Calendar.currentMonth);
                  });
                },
                child: Icon(Icons.arrow_back_ios_new_rounded),
              ),
              Text(Calendar.currentMonth, style: TextStyle(fontSize: 40)),
              TextButton(
                onPressed: () {
                  setState(() {
                    // Go to next month
                    if (widget.currentMonth == "December") {
                      Calendar.currentMonth = "January";
                      offset = 3;
                    } else {
                      Calendar.currentMonth = monthsToInt.keys.elementAt(
                        monthsToInt[widget.currentMonth]!,
                      );
                      widget.currentMonth = Calendar.currentMonth;
                      ChangeCalendarMonth(Calendar.currentMonth);
                    }
                  });
                },
                child: Icon(Icons.arrow_forward_ios_rounded),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text("Mon", textAlign: TextAlign.center),
              Text("Tue", textAlign: TextAlign.center),
              Text("Wed", textAlign: TextAlign.center),
              Text("Thu", textAlign: TextAlign.center),
              Text("Fri", textAlign: TextAlign.center),
              Text("Sat", textAlign: TextAlign.center),
              Text("Sun", textAlign: TextAlign.center),
            ],
          ),

          for (var i = 0; i < 5; i++) // For loop creating widgets
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (i == 0)
                  for (var e = 0; e < offset; e++)
                    Container(
                      width: MediaQuery.of(context).size.width / 10,
                      height: 5,
                    ),
                for (var e = 0 + (i < 1 ? offset : 0); e < 7; e++)
                  if (i * 7 + e + 1 - offset <=
                      daysPerMonth[widget.currentMonth]!)
                    Frame(
                      month: monthsToInt[widget.currentMonth]!,
                      day: i * 7 + e + 1 - offset,
                      username: widget.username,
                    )
                  else
                    Container(
                      width: MediaQuery.of(context).size.width / 1.1 / 7,
                      height: 55,
                    ),
              ],
            ),
        ],
      ),
    );
  }
}

void ChangeCalendarMonth(String month) {
  Calendar.currentMonth = month;
  offset = (offset + daysPerMonth[month]!) % 7;
}
