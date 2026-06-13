import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:khomo/core/themes/appspacing.dart';
import 'package:khomo/core/utils/snackbar_service.dart';
import 'package:khomo/features/auth/repositories/userdatarepo.dart';
import 'package:khomo/features/auth/providers/user_provider.dart';
import 'package:khomo/shared/widgets/text_fields.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';
import 'package:xtools/xtools.dart';

class Completeprofile extends ConsumerStatefulWidget {
  const Completeprofile({super.key});

  @override
  ConsumerState<Completeprofile> createState() => _CompleteprofileState();
}

class _CompleteprofileState extends ConsumerState<Completeprofile> {
  final _fullname = TextEditingController();
  final _tel = TextEditingController();
  String selectedRole = "";
  final _formKey = GlobalKey<FormState>();
  final _userRepo = Userdatarepo();

  final List<Map<String, dynamic>> optionData = [
    {
      "icon": Symbols.house,
      "Title": "Find accommodation",
      "description":
          "Browse verified rental properties that match your budget and location.",
      "value": "consumer",
    },

    {
      "icon": Symbols.real_estate_agent_rounded,
      "Title": "Post Properties",
      "description":
          "Advertise your property and connect with potential tenants",
      "value": "producer",
    },
  ];

  Future validateForm() async {
    if (selectedRole.trim().isEmpty) {
      SnackbarService.showError("Choose an option to proceed with");
      return;
    }

    if (_formKey.currentState!.validate()) {
      final phone = "+265${_tel.text}";
      final name = _fullname.text.trim();
      final role = selectedRole.trim();

      try {
        await _userRepo.createProfile(name, role, phone);
        await ref.read(userProvider.notifier).refresh();
        if(mounted){
          context.go('/');
        }
      } catch (e,_) {
        debugPrintStack();
        SnackbarService.showFromException(e);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: SvgPicture.asset(
          "assets/logos/khomo.svg",
          colorFilter: ColorFilter.mode(theme.primaryColor, BlendMode.srcIn),
          height: 20,
        ),
        actionsPadding: EdgeInsets.zero,
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                "Complete Your Profile",
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text("Tell us a few more details about yourself."),
              SizedBox(height: Appspacing.xxl),

              //DATA FORM
              Form(
                key: _formKey,
                child: Column(
                  spacing: Appspacing.md,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    //TEXT FIELDS
                    Appfield(
                      label: "Full name",
                      controller: _fullname,
                      prefixIcon: Symbols.person_rounded,
                    ),
                    Appfield(
                      label: "Mobile Number",
                      controller: _tel,
                      isPhone: true,
                      prefixIcon: Symbols.call,
                    ),

                    SizedBox(height: Appspacing.md),
                    Text(
                      "Select your primary goal:",
                      style: theme.textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    /// OPTIONS
                    ...optionData.map(
                      (opt) =>
                          _buildOption(opt, selectedRole == opt["value"], () {
                            setState(() {
                              selectedRole = opt["value"];
                            });
                          }),
                    ),

                    //SUBMIT BUTTON
                    SizedBox(height: Appspacing.lg),
                    XLoadingButton(
                      label: "Finish",
                      onPressed: () => validateForm(),
                    ),
                  ],
                ),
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
        padding: const EdgeInsets.all(16),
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
                    option["Title"],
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
