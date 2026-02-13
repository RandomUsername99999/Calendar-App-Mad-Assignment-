import 'package:assignment/Calendar.dart';
import 'package:assignment/Datastore.dart';
import 'package:assignment/FriendsPage.dart';
import 'package:assignment/Login.dart';
import 'package:assignment/SettingsPage.dart';
import 'package:flutter/material.dart';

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

class ProfilePage extends StatelessWidget {
  static String currentMonth = "January";
  final String username;
  final String profileUser;
  const ProfilePage({
    super.key,
    required this.username,
    required this.profileUser,
  });
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            color: Colors.blue,
            width: MediaQuery.of(context).size.width / 1.1,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Profile",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 25,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.start,
                ),
                Text(
                  "Manage your account",
                  style: TextStyle(color: Colors.white),
                  textAlign: TextAlign.start,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Image.network(
                          "https://cdn-icons-png.flaticon.com/512/149/149071.png",
                          fit: BoxFit.contain,
                          height: 50,
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return CircularProgressIndicator(); // Shown while loading
                          },
                          errorBuilder: (context, error, stackTrace) {
                            return Icon(
                              Icons.broken_image,
                            ); // Shown if error occurs
                          },
                        ),
                        Text(
                          profileUser,
                          style: TextStyle(color: Colors.white),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute<void>(
                                builder: (context) => FriendsPage(
                                  username: username,
                                  profileUser: profileUser,
                                ),
                              ),
                            );
                          },
                          child: Container(
                            padding: EdgeInsets.all(8),
                            child: Column(
                              children: [
                                Text(
                                  "${getfriends(profileUser).length - 1}",
                                  style: TextStyle(color: Colors.white),
                                ),
                                Text(
                                  "Friends",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ],
                            ),
                            // color: Colors.lightBlue,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.white),
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (username != profileUser &&
                        !getfriends(username).contains(profileUser))
                      ElevatedButton(
                        onPressed: () {
                          //Check if user has already sent
                          if (friendRequests[profileUser]?.contains(username) ==
                              true) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Already Send Request")),
                            );
                            return;
                          }
                          addFriend(username, profileUser);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Friend Request Sent")),
                          );
                        },
                        child: Text("Add Friend"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.blue,
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            color: Colors.white,
            width: MediaQuery.of(context).size.width / 1.1,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                //Total tasks
                Column(
                  children: [
                    Text(
                      getTotalTasks(profileUser).toString(),
                      style: TextStyle(fontSize: 20),
                    ),
                    Text("Total Tasks", style: TextStyle(color: Colors.grey)),
                  ],
                ),
                //Completed
                Column(
                  children: [
                    Text("0", style: TextStyle(fontSize: 20)),
                    Text("Completed", style: TextStyle(color: Colors.grey)),
                  ],
                ),
                //Pending
                Column(
                  children: [
                    Text("0", style: TextStyle(fontSize: 20)),
                    Text("Pending", style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ],
            ),
          ),
          if (username == profileUser)
            //Settings and Logout
            Container(
              width: MediaQuery.of(context).size.width / 1.1,
              child: Column(
                children: [
                  Text("Settings", style: TextStyle(fontSize: 20)),
                  ListTile(
                    leading: Icon(Icons.account_circle_outlined),
                    title: Text("Account"),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (context) =>
                              SettingsPage(username: username),
                        ),
                      );
                    },
                  ),
                  ListTile(
                    leading: Icon(Icons.notifications_outlined),
                    title: Text("Notifications(In Progress)"),
                    onTap: () {
                      // Handle notification settings
                    },
                  ),
                  ListTile(
                    leading: Icon(Icons.lock_outline),
                    title: Text("Privacy(In Progress)"),
                    onTap: () {
                      // Handle privacy settings
                    },
                  ),
                ],
              ),
            ),
          Container(
            width: MediaQuery.of(context).size.width / 2,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute<void>(
                    builder: (context) => const LoginPage(),
                  ),
                );
              },
              child: Text("Log Out", style: TextStyle(color: Colors.red)),
            ),
          ),
          Container(
            color: Colors.white,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (context) => Calendar(username: username),
                      ),
                    );
                  },
                  child: Column(
                    children: [
                      Icon(Icons.calendar_month_outlined, color: Colors.black),
                      Text("Calendar", style: TextStyle(color: Colors.black)),
                    ],
                  ),
                ),
                Column(
                  children: [
                    Icon(Icons.person_outline, color: Colors.blue),
                    Text("Profile", style: TextStyle(color: Colors.blue)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
