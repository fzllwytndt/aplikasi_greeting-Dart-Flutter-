import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'detail_greeting.dart';
import 'package:get/get.dart';

class HalamanTampil extends StatefulWidget {
  const HalamanTampil({super.key});

  @override
  State<HalamanTampil> createState() => _HalamanTampilState();
}

class _HalamanTampilState extends State<HalamanTampil> {
  final TextEditingController greetingController = TextEditingController();
  String textGreeting = '';

  void tampilGreeting() {
    setState(() {
      textGreeting = greetingController.text;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Aplikasi Greeting')),
      body: Column(
        children: [
          TextField(controller: greetingController),
          SizedBox(height: 10),
          TextField(),
          SizedBox(height: 10),
          ElevatedButton(
            onPressed: () {
              tampilGreeting();
            },
            child: Text('Tampil'),
          ),
          ElevatedButton(
            onPressed: () {
              Get.to(
                DetailGreeting(greeting: textGreeting),
              );
            },
            child: Text("Ke halaman detail"),
          ),
          Text(textGreeting),
          Row(
           
            children: [
              Icon(Icons.person),
              Text('AI sebagai asisten belajar coding'),
              Icon(Icons.favorite),
            ],
          ),
        ],
      ),
    );
  }
}