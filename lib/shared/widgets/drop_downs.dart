import 'package:flutter/material.dart';
import 'package:khomo/features/properties/models/propertiesmodel.dart';

class DropDownField extends StatelessWidget {
  final TextEditingController controller;
  final void Function(ListingType) onSelected;
  final String? hintText;

  const DropDownField({
    required this.controller,
    required this.onSelected,
    this.hintText,
    super.key
    });

  @override
  Widget build(BuildContext context) {
    return DropdownMenu<ListingType>(
      enableSearch: false,
      initialSelection: ListingType.rent,
      controller:controller ,
      width: double.infinity,
      decorationBuilder: (context, controller) => InputDecoration(
        hintText: 'Listing Type',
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
      dropdownMenuEntries: const [
        DropdownMenuEntry(
          value: ListingType.sale,
          label: 'For Sale',
        ),
        DropdownMenuEntry(
          value: ListingType.rent,
          label: 'For Rent',
        ),
      ],
      onSelected: (value) {
        onSelected(value!);
      },
    );
  }
}

class UnitDropdown extends StatelessWidget {
  final TextEditingController controller;
  final void Function(LandSizeUnit) onSelected;
  final String? hintText;

  const UnitDropdown({
    required this.controller,
    required this.onSelected,
    this.hintText,
    super.key
    });

  @override
  Widget build(BuildContext context) {
    return DropdownMenu<LandSizeUnit>(
      enableSearch: false,
      initialSelection: LandSizeUnit.sqFt,
      controller:controller ,
      width: double.infinity,
      decorationBuilder: (context, controller) => InputDecoration(
        hintText: 'Unit',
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
      dropdownMenuEntries: const [
        DropdownMenuEntry(
          value: LandSizeUnit.sqFt,
          label: 'sqFT',
        ),
        DropdownMenuEntry(
          value: LandSizeUnit.sqM,
          label: 'SqM',
        ),
        DropdownMenuEntry(
          value: LandSizeUnit.acre,
          label: 'acres',
        ),
        DropdownMenuEntry(
          value: LandSizeUnit.hectare,
          label: 'hectares',
        ),
      ],
      onSelected: (value) {
        onSelected(value!);
      },
    );
  }
}

class LandUsageDropDown extends StatelessWidget {
  final TextEditingController controller;
  final void Function(LandType) onSelected;
  final String? hintText;

  const LandUsageDropDown({
    required this.controller,
    required this.onSelected,
    this.hintText,
    super.key
    });

  @override
  Widget build(BuildContext context) {
    return DropdownMenu<LandType>(
      enableSearch: false,
      initialSelection: LandType.residential,
      controller:controller ,
      width: double.infinity,
      decorationBuilder: (context, controller) => InputDecoration(
        hintText: 'Unit',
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
      dropdownMenuEntries: const [
        DropdownMenuEntry(
          value: LandType.residential,
          label: 'Residential',
        ),
        DropdownMenuEntry(
          value: LandType.agricultural,
          label: 'Agricultural',
        ),
        DropdownMenuEntry(
          value: LandType.commercial,
          label: 'Commercial',
        ),
        DropdownMenuEntry(
          value: LandType.industrial,
          label: 'Industrial',
        ),
      ],
      onSelected: (value) {
        onSelected(value!);
      },
    );
  }
}