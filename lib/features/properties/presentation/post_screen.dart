import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:khomo/core/Themes/appspacing.dart';
import 'package:xtools/xtools.dart';

class Postscreen extends StatefulWidget {
  const Postscreen({super.key});

  @override
  State<Postscreen> createState() => _PostscreenState();
}

class _PostscreenState extends State<Postscreen> {

    final List<Map<String,dynamic>> options = [
      {"icon":Icons.house_rounded,"title":"House","description":"Independent homes and villas"},
      // {"icon":Icons.door_front_door_rounded,"title":"Room","value":"apartment"},
      {"icon":Icons.location_city_outlined,"title":"Apartment","description":"Flats and residential units"},
      {"icon":Icons.apartment_rounded,"title":"Hostel","description":"Student and worker accommodation"},
      {"icon":Icons.landscape_rounded,"title":"Land","description":"Plots and vacant land"},
    ];

    String selectedOpt = "";

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: XButton(
                    height: 50.h,
                    label: "Continue to Details",
                    onPressed: selectedOpt.trim().isEmpty ? null : (){
                      context.push("/createPost/details",extra: selectedOpt);
                    },
                ),
          ),
      ),
      appBar: AppBar(
        title: Text("Step 1 of 3"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(12),
          child: Column(
            children: [
              Text("Select a Listing Category",style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w600,
                letterSpacing: -1
              ),),
              SizedBox(height: Appspacing.sm,),
              Text("Select the category that best matches your property.",style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.hintColor
              ),),
              SizedBox(height: Appspacing.xxl,),
              Column(
                spacing: Appspacing.md,
                children: [
                  ...options.map((option) => _buildOption(
                    option, selectedOpt == option["title"], ()=>setState(() {
                      selectedOpt = option["title"];
                    })
                  )),
                ]
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOption(
    Map<String, dynamic> option,
    bool isSelected,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(16),

          border: Border.all(
            color: isSelected
                ? Theme.of(context).primaryColor
                : Theme.of(context).colorScheme.surfaceContainerHighest,
            width: isSelected ? 2 : 1,
          ),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),

        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor.withValues(alpha: .1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                option["icon"],
                color: Theme.of(context).primaryColor,
                size: 22,
              ),
            ),

            const SizedBox(width: 14),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    option["title"],
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    option["description"],
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.grey.shade600,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),

            if (isSelected)
              Icon(Icons.check_circle, color: Theme.of(context).primaryColor),
          ],
        ),
      ),
    );
  }
}