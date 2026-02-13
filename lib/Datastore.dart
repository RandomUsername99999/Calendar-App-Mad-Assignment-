var users = {
  'RandomUser': 'Password',
  'SecondUser': 'Another_Password',
  'JohnDoe': 'Hacker123',
  'HackingCalendar': 'Hacks',
};

var friends = {
  'RandomUser': {'', 'SecondUser'},
  'SecondUser': {'', 'RandomUser'},
  'JohnDoe': {''},
  'HackingCalendar': {''},
};

var friendRequests = {
  'RandomUser': [],
  'SecondUser': ['JohnDoe'],
  'JohnDoe': [],
  'HackingCalendar': [],
};

var tasks = {
  'JohnDoe': {
    'January': {1: 'New Year PARTY', 25: 'Simple task'},
  },
  'RandomUser': {'January': {}},
  'SecondUser': {'January': {}},
  'HackingCalendar': {'January': {}},
};

var profilePictures = {
  'JohnDoe': 'https://cdn-icons-png.flaticon.com/512/149/149071.png',
  'RandomUser': 'https://cdn-icons-png.flaticon.com/512/149/149071.png',
  'SecondUser': 'https://cdn-icons-png.flaticon.com/512/149/149071.png',
  'HackingCalendar': 'https://cdn-icons-png.flaticon.com/512/149/149071.png',
};

String? getPass(String username) {
  return users[username];
}

void addUser(String username, String password) {
  users[username] = password;
  friends[username] = {''};
  friendRequests[username] = [];
  tasks[username] = {};
  profilePictures[username] =
      "https://cdn-icons-png.flaticon.com/512/149/149071.png";
}

void addTask(String username, String month, int day, String description) {
  //If month doesnt exist make it
  if (tasks[username]![month] == null) {
    tasks[username]![month] = {};
  }
  var myDict = tasks[username]![month]![day];

  if (myDict == description) {
    print('Task added successfully.');
  } else {
    tasks[username]![month]![day] = description;
    print('Task added successfully.');
  }
}

bool doesUserExist(String username) {
  return users.containsKey(username);
}

void deleteTask(String username, String month, int day) {
  tasks[username]![month]!.remove(day);
}

List<String> getTasks(String username, String month) {
  var tasksList = <String>[];
  tasks[username]![month]!.forEach((day, task) {
    tasksList.add(task);
  });
  return tasksList;
}

String getTask(String username, String month, int day) {
  return tasks[username]?[month]?[day] ?? "";
}

void addFriend(String user, String friend) {
  if (friendRequests[friend]?.contains(user) == true ||
      friends[user]?.contains(friend) == true) {
    return;
  }
  friendRequests[friend]?.add(user);
}

void acceptFriendRequest(String user, String user2) {
  friendRequests[user]?.remove(user2);
  friends[user]?.add(user2);
  friends[user2]?.add(user);
}

void declineFriendRequest(String user, String user2) {
  friendRequests[user]?.remove(user2);
}

void removeFriend(String user, String friend) {
  friends[user]?.remove(friend);
  friends[friend]?.remove(user);
}

void removeTask(String username, String month, int day) {
  tasks[username]?[month]?.remove(day);
}

var getfriends = (String username) => friends[username]?.toList() ?? [];

int getTotalTasks(String username) {
  int totalTasks = 0;
  tasks[username]?.forEach((month, dayTasks) {
    totalTasks += dayTasks.length;
  });
  return totalTasks;
}

void changePassword(String username, String newPassword) {
  users[username] = newPassword;
}

void changeProfilePicture(String username, String newPicture) {
  profilePictures[username] = newPicture;
}
