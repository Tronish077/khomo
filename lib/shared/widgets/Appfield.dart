import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:xtools/xtools.dart';

class Appfield extends StatelessWidget {
  final TextEditingController controller;
  final IconData? prefixIcon;
  final String label;
  final bool isEmail;
  final bool isPhone;

  const Appfield({
    super.key,
    required this.controller,
    required this.label,
    this.prefixIcon,
    this.isEmail = false,
    this.isPhone = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      maxLength: isPhone == true ? 9 : null,
      inputFormatters: [
       isPhone == true ? FilteringTextInputFormatter.digitsOnly : FilteringTextInputFormatter.singleLineFormatter,
      ],
      keyboardType: isPhone ? TextInputType.number : isEmail ? TextInputType.emailAddress : TextInputType.text,
      decoration: InputDecoration(
        hintText: isPhone ? "Mobile Number" : label,

        filled: true,
        fillColor: Theme.of(context).colorScheme.surfaceContainer,

        prefixIcon: isPhone
            ? IntrinsicWidth(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(width: 12),

                    Icon(
                      Symbols.phone_rounded,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),

                    const SizedBox(width: 8),

                    Text(
                      "+265",
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),

                    const SizedBox(width: 8),
                  ],
                ),
              )
            : (prefixIcon != null
                ? Icon(
                    prefixIcon,
                    color: Theme.of(context)
                        .colorScheme
                        .onSurfaceVariant,
                  )
                : null),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.surfaceContainer,
            width: 2,
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.primary,
            width: 2,
          ),
        ),

        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.error,
          ),
        ),

        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.error,
            width: 2,
          ),
        ),
      ),

      validator: isEmail
          ? XFormValidator.email()
          : isPhone ? 
          (value){
            if (value == null || value.trim().isEmpty || value.length < 9) {
                return "Invalid mobile number";
              }
              
              return null; 
          }
          :(value) {
              if (value == null || value.trim().isEmpty) {
                return "This field is required";
              }
              
              return null;
            },
    );
  }
}