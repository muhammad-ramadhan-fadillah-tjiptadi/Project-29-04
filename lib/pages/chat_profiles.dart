import 'package:flutter/material.dart';

class ChatProfiles extends StatelessWidget {
  final Map<String, String> data;

  const ChatProfiles({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(data['pengirim'] ?? '')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("To: ${data['penerima']}", style: TextStyle(fontSize: 16)),
            Text("Pesan: ${data['isiPesan']}", style: TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
