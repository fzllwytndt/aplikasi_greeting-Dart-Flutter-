import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DetailGreeting extends StatelessWidget {
  final String greeting;
  const DetailGreeting({super.key, required this.greeting});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Text(greeting),
          ElevatedButton(
            onPressed: () {
             Get.back();
            },
            child: Text('kembali'),
          ),
        ],
      ),
    );
  }
}