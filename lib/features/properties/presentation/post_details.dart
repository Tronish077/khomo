import 'package:flutter/material.dart';
import 'package:khomo/features/properties/presentation/house_post.dart';

class Postdetails extends StatefulWidget {
  final String selectedOpt;

  const Postdetails({super.key, required this.selectedOpt});

  @override
  State<Postdetails> createState() => _PostdetailsState();
}

class _PostdetailsState extends State<Postdetails> {
  Widget chooseScreen() {
    switch (widget.selectedOpt) {
      case "House":
        return const Housepost();

      default:
        return const Housepost();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        title: Text("${widget.selectedOpt} details")),
      body: chooseScreen(),
    );
  }
}
