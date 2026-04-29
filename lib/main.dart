import 'package:flutter/material.dart';
import 'package:project_29_04/pages/chat_profiles.dart';
import 'package:project_29_04/pages/second_page.dart';
import 'package:project_29_04/pages/delete_chats.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  TextEditingController teksNama = TextEditingController();
  TextEditingController teksNis = TextEditingController();
  TextEditingController teksRayon = TextEditingController();

  List<String> penampungTeks = [];

  void tambahData() {
    setState(() {
      penampungTeks.add(teksNama.text);
      penampungTeks.add(teksNis.text);
      penampungTeks.add(teksRayon.text);
      teksNama.clear();
      teksNis.clear();
      teksRayon.clear();
    });
  }

  void hapusData() {
    setState(() {
      penampungTeks.removeLast();
    });
  }

  // Map Chats
  List<Map<String, String>> chats = [
    {"pengirim": "Ghulam", "penerima": "Tegar", "isiPesan": "Halo"},
    {"pengirim": "Tegar", "penerima": "Ghulam", "isiPesan": "Ngopi"},
  ];

  List<Map<String, String>> deletedChats = [];

  void hapusChat(index) {
    final deletedChat = chats[index];
    setState(() {
      deletedChats.add(deletedChat);
      chats.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: const Text("Widget Input"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        // child: Column(
        //   children: [
        //     // Text(
        //     //   penampungTeks.toString(),
        //     //   style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        //     // ),
        //     // const SizedBox(height: 16),
        //     // TextField(
        //     //   controller: teksNama,
        //     //   decoration: const InputDecoration(labelText: "Nama"),
        //     // ),
        //     // TextField(
        //     //   controller: teksNis,
        //     //   decoration: const InputDecoration(labelText: "NIS"),
        //     // ),
        //     // TextField(
        //     //   controller: teksRayon,
        //     //   decoration: const InputDecoration(labelText: "Rayon"),
        //     // ),
        //     // const SizedBox(height: 24),
        //     // Row(
        //     //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        //     //   children: [
        //     //     ElevatedButton(
        //     //       onPressed: tambahData,
        //     //       child: const Text("Input Data"),
        //     //     ),
        //     //     ElevatedButton(
        //     //       onPressed: hapusData,
        //     //       child: const Text("Hapus data"),
        //     //     ),
        //     //   ],
        //     // ),

        //     // Text(dataChats[0]["isiPesan"].toString()),
            
        //     ListTile(
        //       leading: Icon(Icons.person),
        //       title: Text(
        //         chats[1]["penerima"].toString(),
        //         style: const TextStyle(
        //           fontSize: 16,
        //           fontWeight: FontWeight.bold,
        //         ),
        //       ),
        //       subtitle: Text(chats[1]["isiPesan"].toString()),
        //     ),
        //   ],
        // ),
        child: ListView.builder(
          itemCount: chats.length,
          itemBuilder: (context, index) {
            return ListTile(  
              leading: Icon(Icons.person),
              title: Text(chats[index]["pengirim"].toString()),
              subtitle: Text(chats[index]["isiPesan"].toString()),
              onLongPress: () {
                hapusChat(index);
              },
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ChatProfiles(
                      data: chats[index],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DeleteChats(deletedChats: deletedChats),
            ),
          );
        },
        child: const Icon(Icons.delete_outline),
      ),
    );
  }
}
