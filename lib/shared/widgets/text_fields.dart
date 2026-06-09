import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:khomo/shared/widgets/city_delegate.dart';
import 'package:xtools/xtools.dart';

class DistrictField extends StatelessWidget {
  final TextEditingController controller;

  const DistrictField({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      readOnly: true,
      onTap: () async {
        final district = await showSearch<String>(
          context: context,
          delegate: DistrictSearchDelegate(),
        );

        if (district != null && district.isNotEmpty) {
          controller.text = district;
        }
      },
      decoration: InputDecoration(
        filled: true,
        fillColor: Theme.of(context).colorScheme.surfaceContainer,
        hintText: 'Select District',
        hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).hintColor,
            ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        suffixIcon: const Icon(Icons.search),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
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
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Please select a district';
        }
        return null;
      },
    );
  }
}

class Pricefield extends StatelessWidget {
  final TextEditingController controller;
  final String label;

  const Pricefield({
    super.key,
    required this.controller,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      inputFormatters: [
       FilteringTextInputFormatter.digitsOnly,
      ],
      keyboardType: TextInputType.number ,
      decoration: InputDecoration(
        hintText: label,
        hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).hintColor,
            ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        filled: true,
        fillColor: Theme.of(context).colorScheme.surfaceContainer,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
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
      validator:
          (value){
            if (value == null || value.trim().isEmpty) {
                return "Enter a price";
              }

              final price = int.tryParse(value);

              if(price == null  || price <= 100){
                return "Enter a valid price";
              }
              
              return null; 
          }
    );
  }
}

class CounterField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final bool? isDecimal;
  final IconData? prefixIcon;

  const CounterField({
    super.key,
    required this.controller,
    required this.label,
    this.prefixIcon,
    this.isDecimal
    });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return TextFormField(
      controller: controller,
      textInputAction: TextInputAction.next,
      keyboardType: isDecimal == true ? TextInputType.numberWithOptions(decimal: true) : TextInputType.number,
      inputFormatters: [
        if(isDecimal == false || isDecimal == null) FilteringTextInputFormatter.digitsOnly
      ],
      decoration: InputDecoration(
        hintText: label,
        hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).hintColor,
            ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        filled: true,
        fillColor: theme.colorScheme.surfaceContainer,
        prefixIcon: prefixIcon != null
                ? Icon(
                    prefixIcon,
                    color: Theme.of(context)
                        .colorScheme
                        .onSurfaceVariant,
                  )
                : null,
        
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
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
      validator: (value){
        if(value == null || value.toString().trim().isEmpty){
          return "This field is required";
        }

        if(isDecimal == true && double.tryParse(value) == null){
            return "Enter a valid number";
        }


        if(isDecimal == false){
            final num = int.tryParse(value);
            if(num == null || num < 0){
              return "Provide valid input";
            }
        }

        return null;
      },
    );
  }
}

class Appfield extends StatelessWidget {
  final TextEditingController controller;
  final IconData? prefixIcon;
  final bool? isDescription;
  final String label;
  final bool isEmail;
  final bool isPhone;

  const Appfield({
    super.key,
    required this.controller,
    required this.label,
    this.isDescription = false,
    this.prefixIcon,
    this.isEmail = false,
    this.isPhone = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      maxLength: isPhone == true ? 9 : null,
      minLines: isDescription == true ? 5 : 1,
      maxLines: isDescription == true ? 8 : 1,
      inputFormatters: [
        if (isPhone) FilteringTextInputFormatter.digitsOnly,
      ],
      textInputAction: isDescription == true ? TextInputAction.newline: TextInputAction.next,
      keyboardType: isPhone ? 
        TextInputType.number : isEmail ?
           TextInputType.emailAddress : isDescription == true ?
            TextInputType.multiline : TextInputType.text,
      decoration: InputDecoration(
        hintText: isPhone ? "Mobile Number" : label,
        hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).hintColor,
            ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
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
          borderSide: BorderSide.none,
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