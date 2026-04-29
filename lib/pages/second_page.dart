import 'package:flutter/material.dart';

class SecondPage extends StatelessWidget {
  final String penerimaTeks;
  final String isiPesan;

  const SecondPage({Key? key, required this.penerimaTeks, required this.isiPesan}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Second Page"),
      ),
      body: Center(child: Text(penerimaTeks, style: TextStyle(fontSize: 24))),
    );
  }
}
