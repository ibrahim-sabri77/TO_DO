import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class UserModel {
  final int id;
  final String name;
  final String phone;

  UserModel({required this.id, required this.name, required this.phone});
}

class users_screen extends StatelessWidget {
  List<UserModel> users = [
    UserModel(id: 1, name: 'ibrahim sabry', phone: '+201032672914'),
    UserModel(id: 2, name: 'mohamed sayed', phone: '+205555555578'),
    UserModel(id: 3, name: 'abdalla ahmed', phone: '+201111111111'),
    UserModel(id: 4, name: 'ahmed mohamed', phone: '+201555555555'),
    UserModel(id: 5, name: 'mahmoud ahmed', phone: '+201748522222'),
    UserModel(id: 6, name: 'sayed mohamed', phone: '+201014542555'),
    UserModel(id: 7, name: 'mohamed ahmed', phone: '+201123456789'),
    UserModel(id: 8, name: 'new user 11', phone: '+201121111144'),
    UserModel(id: 9, name: 'new user', phone: '+201252222222'),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blue, title: Text('Users')),
      body: ListView.separated(
        itemBuilder: (context, index) => buildUserItem(users[index]),
        separatorBuilder: (context, index) => Padding(
          padding: const EdgeInsetsDirectional.only(start: 20),
          child: Container(
            width: double.infinity,
            height: 1,
            color: Colors.grey,
          ),
        ),
        itemCount: users.length,
      ),
    );
  }

  Widget buildUserItem(UserModel users) => Padding(
    padding: const EdgeInsets.all(20.0),
    child: Row(
      children: [
        CircleAvatar(
          radius: 25,
          backgroundColor: Colors.blue,
          child: Text(
            '${users.id}',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
        ),
        SizedBox(width: 20),
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${users.name}',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text('${users.phone}', style: TextStyle(color: Colors.grey)),
          ],
        ),
      ],
    ),
  );
}
