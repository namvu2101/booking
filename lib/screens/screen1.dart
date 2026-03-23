import 'package:flutter/material.dart';
import 'package:new_app/screens/detail.dart';

class Friend {
  final String first_name;
  final String last_name;
  final int age;

  Friend({
    required this.first_name,
    required this.last_name,
    required this.age,
  });
  static List<Friend> getListFriends() {
    return [
      Friend(first_name: 'Adam', last_name: 'WarLock', age: 34),
      Friend(first_name: 'Steve', last_name: 'Rogers', age: 28),
      Friend(first_name: 'Tony', last_name: 'Stark', age: 45),
      Friend(first_name: 'Bruce', last_name: 'Banner', age: 40),
      Friend(first_name: 'Natasha', last_name: 'Romanoff', age: 32),
      Friend(first_name: 'Clint', last_name: 'Barton', age: 38),
      Friend(first_name: 'Caption', last_name: 'America', age: 70),
      Friend(first_name: 'Thor', last_name: 'Odinson', age: 1500),
      Friend(first_name: 'Wanda', last_name: 'Maximoff', age: 29),
      Friend(first_name: 'Peter', last_name: 'Parker', age: 21),
    ];
  }

  static List<String> getListFriendNames() {
    return getListFriends()
        .map((friend) => '${friend.first_name} ${friend.last_name}')
        .toList();
  }

  static Friend getFriend(String friendName) {
    return getListFriends().firstWhere((f) => f.first_name == friendName);
  }
}

class Screen1 extends StatelessWidget {
  const Screen1({super.key});

  @override
  Widget build(BuildContext context) {
    List<Friend> friendNames = Friend.getListFriends();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Friends List'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView.builder(
        itemCount: friendNames.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return Detail(
                      first_name: friendNames[index].first_name,
                      info: friendNames[index],
                    );
                  },
                ),
              );
            },
            child: Container(
              alignment: Alignment.center,
              margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(8),
              ),
              child: ListTile(
                title: Text(
                  '${friendNames[index].first_name} ${friendNames[index].last_name}',
                ),
                textColor: Colors.white,
                titleTextStyle: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
