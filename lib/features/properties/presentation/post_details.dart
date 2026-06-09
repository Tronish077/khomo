import 'package:flutter/material.dart';
import 'package:khomo/features/properties/presentation/hostel_post.dart';
import 'package:khomo/features/properties/presentation/house_post.dart';
import 'package:khomo/features/properties/presentation/land_post.dart';
import 'package:khomo/features/properties/presentation/quarters_post.dart';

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

      case "Quarters":
        return const Quarterspost();

      case "Hostel":
        return const Hostelpost();
      
      case "Land":
        return const Landpost();
        
      default:
        return const Housepost();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        backgroundColor: theme.colorScheme.surface,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.selectedOpt,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
                letterSpacing: -0.5,
              ),
            ),
            Text(
              "Step 2 of 2 — Property details",
              style: theme.textTheme.bodySmall?.copyWith(color: theme.hintColor),
            ),
          ],
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(3),
          child: LinearProgressIndicator(
            value: 1.0,
            backgroundColor: theme.colorScheme.surfaceContainerHigh,
            valueColor: AlwaysStoppedAnimation(theme.colorScheme.primary),
            minHeight: 3,
          ),
        ),
      ),
      body: chooseScreen(),
    );
  }
}
