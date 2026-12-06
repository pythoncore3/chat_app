import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:minimal_chat_app/services/chat_service.dart';

class UsersScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> {
  final ChatService _chatService = ChatService();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              FirebaseAuth.instance.signOut();
            },
            icon: Icon(Icons.logout),
          ),
        ],
      ),
      body: StreamBuilder(
        stream: _chatService.getAllUser(),
        builder: (context, snapshot) {
          print(1);
          if (snapshot.connectionState == ConnectionState.waiting) {
            return CircularProgressIndicator();
          }
          if (snapshot.hasError) {
            print(2);
            print(snapshot.error.toString());
            return Text(snapshot.error.toString());
          }
          if (snapshot.hasData) {
            print(3);
            final allUser = snapshot.data!;
            return ListView.builder(
              itemCount: allUser.length,
              itemBuilder: (context, index) {
                final email = allUser[index]['email'];
                print(email);
                return Container(
                  padding: EdgeInsets.all(16),
                  margin: EdgeInsets.symmetric(horizontal: 24, vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(children: [Icon(Icons.person), Text(email)]),
                );
              },
            );
          }
          return SizedBox.shrink();
        },
      ),
    );
  }
}
