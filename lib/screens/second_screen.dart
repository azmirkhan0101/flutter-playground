import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:universal_flutter_practice/screens/first_screen.dart';

class SecondScreen extends StatefulWidget {
  const SecondScreen({super.key});

  @override
  State<SecondScreen> createState() => _SecondScreenState();
}

class _SecondScreenState extends State<SecondScreen> {

  var num = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          
          ElevatedButton(
              child: Text("Value: ${num}"),
              onPressed: (){
                setState(() {
                  num++;
                });
                //Navigator.pop(context);
              }),
        ]
      ),
    );
  }
}
