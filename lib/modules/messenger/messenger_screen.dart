import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/gestures.dart';


class messenger_screen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 20,
        title: Row(
          children: [
            CircleAvatar(
              radius: 23.0,
              backgroundImage: NetworkImage(
                'https://scontent.fcai20-6.fna.fbcdn.net/v/t39.30808-1/547391216_2494580674243699_4022066095597033961_n.jpg?stp=dst-jpg_s200x200_tt6&_nc_cat=109&ccb=1-7&_nc_sid=e99d92&_nc_eui2=AeEu7u6BxK4IKb3zDlKJm3gOAQq_stKZeAwBCr-y0pl4DBoBQcKVN1SmggNWlA9GVw4hqLZ_t9-npGduEI7V10P9&_nc_ohc=tgXkEuG_CDsQ7kNvwFAtTr4&_nc_oc=Adk8UN8F-L5XKZdPOFEyq_bt1KsMbbMfuYWe5J1Rxbw5D7Kk3ug_Pm3SeYP9-YRykeQ&_nc_zt=24&_nc_ht=scontent.fcai20-6.fna&_nc_gid=UQUnxHSaPYxy6EJdxPR02Q&oh=00_AfbrJRkOqfpHmtPzxI5MaYfNxG9MbBaeGK34AktjjhetXA&oe=68CEF5AE',
              ),
            ),
            SizedBox(width: 12),
            Text('Chats', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: CircleAvatar(
              radius: 15.0,
              child: Icon(Icons.camera_alt, color: Colors.black),
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: CircleAvatar(
              radius: 15.0,
              child: Icon(Icons.edit, color: Colors.black),
            ),
          ),
          SizedBox(width: 13),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5.0),
                  color: Colors.grey[400],
                ),
                padding: EdgeInsets.all(7),
                child: Row(
                  children: [
                    Icon(Icons.search),
                    SizedBox(width: 10),
                    Text('search'),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Container(
                height:100.0,
                child: ListView.separated(
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) => buildStoryItem(),
                  separatorBuilder: (context, index) =>SizedBox(width: 15,),
                  itemCount: 8,
                ),
              ),
              SizedBox(height: 15,),
              ListView.separated(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (context, index) => buildChatItem(),
                separatorBuilder: (context, index) => SizedBox(height: 10,),
                itemCount: 15,
              ),
            ],
          ),
        ),
      ),
    );
  }
  Widget buildChatItem() => Row(
    children: [
      Stack(
        alignment: AlignmentDirectional.bottomEnd,
        children: [
          CircleAvatar(
            radius: 30,
            backgroundImage: NetworkImage(
              'https://scontent.fcai20-6.fna.fbcdn.net/v/t39.30808-1/547391216_2494580674243699_4022066095597033961_n.jpg?stp=dst-jpg_s200x200_tt6&_nc_cat=109&ccb=1-7&_nc_sid=e99d92&_nc_eui2=AeEu7u6BxK4IKb3zDlKJm3gOAQq_stKZeAwBCr-y0pl4DBoBQcKVN1SmggNWlA9GVw4hqLZ_t9-npGduEI7V10P9&_nc_ohc=tgXkEuG_CDsQ7kNvwFAtTr4&_nc_oc=Adk8UN8F-L5XKZdPOFEyq_bt1KsMbbMfuYWe5J1Rxbw5D7Kk3ug_Pm3SeYP9-YRykeQ&_nc_zt=24&_nc_ht=scontent.fcai20-6.fna&_nc_gid=UQUnxHSaPYxy6EJdxPR02Q&oh=00_AfbrJRkOqfpHmtPzxI5MaYfNxG9MbBaeGK34AktjjhetXA&oe=68CEF5AEhttps://scontent.fcai20-6.fna.fbcdn.net/v/t39.30808-1/547391216_2494580674243699_4022066095597033961_n.jpg?stp=dst-jpg_s200x200_tt6&_nc_cat=109&ccb=1-7&_nc_sid=e99d92&_nc_eui2=AeEu7u6BxK4IKb3zDlKJm3gOAQq_stKZeAwBCr-y0pl4DBoBQcKVN1SmggNWlA9GVw4hqLZ_t9-npGduEI7V10P9&_nc_ohc=tgXkEuG_CDsQ7kNvwFAtTr4&_nc_oc=Adk8UN8F-L5XKZdPOFEyq_bt1KsMbbMfuYWe5J1Rxbw5D7Kk3ug_Pm3SeYP9-YRykeQ&_nc_zt=24&_nc_ht=scontent.fcai20-6.fna&_nc_gid=UQUnxHSaPYxy6EJdxPR02Q&oh=00_AfbrJRkOqfpHmtPzxI5MaYfNxG9MbBaeGK34AktjjhetXA&oe=68CEF5AE',
            ),
          ),
          CircleAvatar(
            radius: 7.5,
            backgroundColor: Colors.white,
          ),
          Padding(
            padding: const EdgeInsetsDirectional.only(
              bottom: 3,
              end: 3,
            ),
            child: CircleAvatar(
              radius: 5,
              backgroundColor: Colors.blue,
            ),
          ),
        ],
      ),
      SizedBox(width: 10),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Ibrahim Sabry',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 5),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Hello how are u  ',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text('02:10'),
              ],
            ),
          ],
        ),
      ),
    ],
  );
  Widget buildStoryItem() => Container(
    width: 60,
    child: Column(
      children: [
        Stack(
          alignment: AlignmentDirectional.bottomEnd,
          children: [
            CircleAvatar(
              radius: 30,
              backgroundImage: NetworkImage(
                'https://scontent.fcai20-6.fna.fbcdn.net/v/t39.30808-1/547391216_2494580674243699_4022066095597033961_n.jpg?stp=dst-jpg_s200x200_tt6&_nc_cat=109&ccb=1-7&_nc_sid=e99d92&_nc_eui2=AeEu7u6BxK4IKb3zDlKJm3gOAQq_stKZeAwBCr-y0pl4DBoBQcKVN1SmggNWlA9GVw4hqLZ_t9-npGduEI7V10P9&_nc_ohc=tgXkEuG_CDsQ7kNvwFAtTr4&_nc_oc=Adk8UN8F-L5XKZdPOFEyq_bt1KsMbbMfuYWe5J1Rxbw5D7Kk3ug_Pm3SeYP9-YRykeQ&_nc_zt=24&_nc_ht=scontent.fcai20-6.fna&_nc_gid=UQUnxHSaPYxy6EJdxPR02Q&oh=00_AfbrJRkOqfpHmtPzxI5MaYfNxG9MbBaeGK34AktjjhetXA&oe=68CEF5AEhttps://scontent.fcai20-6.fna.fbcdn.net/v/t39.30808-1/547391216_2494580674243699_4022066095597033961_n.jpg?stp=dst-jpg_s200x200_tt6&_nc_cat=109&ccb=1-7&_nc_sid=e99d92&_nc_eui2=AeEu7u6BxK4IKb3zDlKJm3gOAQq_stKZeAwBCr-y0pl4DBoBQcKVN1SmggNWlA9GVw4hqLZ_t9-npGduEI7V10P9&_nc_ohc=tgXkEuG_CDsQ7kNvwFAtTr4&_nc_oc=Adk8UN8F-L5XKZdPOFEyq_bt1KsMbbMfuYWe5J1Rxbw5D7Kk3ug_Pm3SeYP9-YRykeQ&_nc_zt=24&_nc_ht=scontent.fcai20-6.fna&_nc_gid=UQUnxHSaPYxy6EJdxPR02Q&oh=00_AfbrJRkOqfpHmtPzxI5MaYfNxG9MbBaeGK34AktjjhetXA&oe=68CEF5AE',
              ),
            ),
            CircleAvatar(
              radius: 7.5,
              backgroundColor: Colors.white,
            ),
            Padding(
              padding: const EdgeInsetsDirectional.only(
                bottom: 3,
                end: 3,
              ),
              child: CircleAvatar(
                radius: 5,
                backgroundColor: Colors.blue,
              ),
            ),
          ],
        ),
        Text(
          'ibrahim Sabry ',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    ),
  );



}
