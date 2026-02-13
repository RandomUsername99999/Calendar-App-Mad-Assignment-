import 'package:assignment/Datastore.dart';
import 'package:assignment/ProfilePage.dart';
import 'package:flutter/material.dart';

TextEditingController searchUserController = TextEditingController();

class FriendsPage extends StatefulWidget {
  final String username;
  final String profileUser;
  const FriendsPage({
    super.key,
    required this.username,
    required this.profileUser,
  });

  @override
  State<FriendsPage> createState() => _FriendsPageState();
}

class _FriendsPageState extends State<FriendsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            color: Colors.blue,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width / 2,
                  child: Text(
                    "${widget.profileUser}'s Friends",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 25,
                      color: Colors.white,
                    ),
                    softWrap: true,
                    textAlign: TextAlign.center,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    width: MediaQuery.of(context).size.width / 5,
                    height: 50,
                    child: TextFormField(
                      controller: searchUserController,
                      textAlign: TextAlign.center,
                    ),
                    color: Colors.white,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    if (searchUserController.text == "") {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Enter a username")),
                      );
                      return;
                    }
                    if (doesUserExist(searchUserController.text) == false) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("User does not exist")),
                      );
                      return;
                    }
                    Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (context) => ProfilePage(
                          username: this.widget.username,
                          profileUser: searchUserController.text,
                        ),
                      ),
                    );
                  },
                  child: Text("Search", style: TextStyle(color: Colors.white)),
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.greenAccent,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: MediaQuery.of(context).size.width / 1.1,
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(10)),
              color: Colors.white,
            ),
            child: Column(
              children: [
                Text(
                  "Friends",
                  style: TextStyle(
                    backgroundColor: Colors.blue,
                    color: Colors.white,
                  ),
                ),
                for (var friend in getfriends(widget.profileUser))
                  if (friend != '')
                    FriendTemplate(username: widget.username, friend: friend),
                if (getfriends(widget.profileUser).isEmpty)
                  Text("No friends yet"),
              ],
            ),
          ),
          //Friend Requests
          if (widget.username == widget.profileUser)
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(10)),
                color: Colors.white,
              ),
              width: MediaQuery.of(context).size.width / 1.1,
              child: Column(
                children: [
                  Text(
                    "Friend Requests",
                    style: TextStyle(
                      backgroundColor: Colors.blue,
                      color: Colors.white,
                    ),
                  ),
                  for (var friendRequest
                      in friendRequests[widget.username] ?? [])
                    FriendRequestTemplate(
                      friendRequest: friendRequest,
                      username: widget.username,
                    ),

                  if (friendRequests[widget.username] == null ||
                      friendRequests[widget.username]!.isEmpty)
                    Text("No friend requests"),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class Frame extends StatelessWidget {
  final String username;
  const Frame({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(child: Text("Friends Page")),
          for (var friend in getfriends(username)) Text(friend),
        ],
      ),
    );
  }
}

class FriendTemplate extends StatefulWidget {
  final String username;
  final String friend;
  const FriendTemplate({
    super.key,
    required this.username,
    required this.friend,
  });

  @override
  State<FriendTemplate> createState() => _FriendTemplateState();
}

class _FriendTemplateState extends State<FriendTemplate> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width / 1.1,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: MediaQuery.of(context).size.width / 5,
            child: Container(
              child: Text(widget.friend, style: TextStyle(fontSize: 12)),
            ),
          ),
          if (widget.username == widget.friend)
            Container(child: Text(" (You)")),
          if (getfriends(widget.username).contains(widget.friend) &&
              widget.username != widget.friend)
            SizedBox(
              width: MediaQuery.of(context).size.width / 5,
              child: ElevatedButton(
                onPressed: () {
                  removeFriend(widget.username, widget.friend);
                  setState(() {});
                },
                child: Text("Unfriend", style: TextStyle(fontSize: 12)),
              ),
            ),
          if (widget.username != widget.friend)
            SizedBox(
              width: MediaQuery.of(context).size.width / 5,
              child: ElevatedButton(
                onPressed: () {
                  if (getfriends(widget.username).contains(widget.friend)) {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text("Already friends")));
                    return;
                  }
                  if (friendRequests[widget.friend]?.contains(
                        widget.username,
                      ) ==
                      true) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Friend request already sent")),
                    );
                    return;
                  }
                  addFriend(widget.username, widget.friend);
                  setState(() {});
                },
                child: Text("Add", style: TextStyle(fontSize: 12)),
              ),
            ),
          //View Profile Button
          SizedBox(
            width: MediaQuery.of(context).size.width / 5,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (context) => ProfilePage(
                      username: widget.username,
                      profileUser: widget.friend,
                    ),
                  ),
                );
              },
              child: Text("View Profile", style: TextStyle(fontSize: 12)),
            ),
          ),
        ],
      ),
    );
  }
}

class FriendRequestTemplate extends StatefulWidget {
  final String friendRequest;
  final String username;
  const FriendRequestTemplate({
    super.key,
    required this.friendRequest,
    required this.username,
  });

  @override
  State<FriendRequestTemplate> createState() => _FriendRequestTemplateState();
}

class _FriendRequestTemplateState extends State<FriendRequestTemplate> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(child: Text("${widget.friendRequest}")),
          ElevatedButton(
            onPressed: () {
              // Accept friend request
              acceptFriendRequest(widget.username, widget.friendRequest);
              setState(() {});
            },
            child: Text("Accept"),
          ),
          ElevatedButton(
            onPressed: () {
              // Reject friend request
              declineFriendRequest(widget.username, widget.friendRequest);
              setState(() {});
            },
            child: Text("Reject"),
          ),
        ],
      ),
    );
  }

  void rejectFriendRequest(String friendRequest, String friendRequest2) {
    friendRequests[friendRequest]?.remove(friendRequest2);
  }
}
