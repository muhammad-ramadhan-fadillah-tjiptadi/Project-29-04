import 'package:flutter/material.dart';

class DeleteChats extends StatelessWidget {
  final List<Map<String, String>> deletedChats;

  const DeleteChats({super.key, required this.deletedChats});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Deleted Chats")),
      body: ListView.builder(
        itemCount: deletedChats.length,
        itemBuilder: (context, index) => ListTile(
          leading: const Icon(Icons.person_off),
          title: Text(deletedChats[index]["pengirim"]!),
          subtitle: Text(deletedChats[index]["isiPesan"]!),
        ),
      ),
    );
  }
}