import 'package:flutter/material.dart';

class Housepost extends StatefulWidget {
  const Housepost({super.key});

  @override
  State<Housepost> createState() => _HousepostState();
}

class _HousepostState extends State<Housepost> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(12),
          child: Column(
            children: [
              Text("Ola amoi")
            ],
          ),
        ),
      ),
    );
  }
}
