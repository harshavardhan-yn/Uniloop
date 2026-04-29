import 'package:flutter/material.dart';

// ==========================================
// CHAT LIST SCREEN
// ==========================================
class ChatListScreen extends StatelessWidget {
  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     appBar: AppBar(title: const Text('Chats', style: TextStyle(fontWeight: FontWeight.bold), ),),
      body: ListView.separated(
        itemCount: 5,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          return ListTile(
            leading: const CircleAvatar(backgroundColor: Colors.teal, child: Icon(Icons.person, color: Colors.white)),
            title: Text('Student Name ${index + 1}'),
            subtitle: const Text('Is the textbook still available?'),
            trailing: const Text('12:45 PM', style: TextStyle(fontSize: 12, color: Colors.grey)),
            onTap: () {},
          );
        },
      ),
    );
  }
}
