import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khomo/core/constants/amenities.dart';
import 'package:khomo/core/themes/appspacing.dart';
import 'package:khomo/core/utils/function_helpers.dart';
import 'package:khomo/core/utils/snackbar_service.dart';
import 'package:khomo/features/properties/models/propertiesmodel.dart';
import 'package:khomo/features/properties/services/property_publisher.dart';
import 'package:khomo/features/properties/shared/widgets/minor_widgets.dart';
import 'package:khomo/shared/widgets/drop_downs.dart';
import 'package:khomo/shared/widgets/image_picker_section.dart';
import 'package:khomo/shared/widgets/text_fields.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';

class Housepost extends ConsumerStatefulWidget {
  const Housepost({super.key});

  @override
  ConsumerState<Housepost> createState() => _HousepostState();
}

class _HousepostState extends ConsumerState<Housepost> {
  final publisher = Publisher();
  final helper = FunctionHelpers();
  final customWidgets = MinorWidgets();

  final publishingNotifier = ValueNotifier<String>("Uploading Photos...");
  final List<String> houseAmenities = Amenities.houseAmenities;

  final _formKey = GlobalKey<FormState>();

  List<File> _compressedImages = [];

  ListingType _transactionType = ListingType.rent;
  final _transType = TextEditingController();
  final _title = TextEditingController();
  final _price = TextEditingController();
  final _city = TextEditingController();
  final _area = TextEditingController();
  final _bedrooms = TextEditingController();
  final _bathrooms = TextEditingController();
  final List<String> _selectedAmenities = [];
  final _description = TextEditingController();

  Future<void> validateForm() async {

      if (!_formKey.currentState!.validate()) {
        return;
      }

    try{
      
      //Push to db
      final property = Propertiesmodel(
          imageUrls: ["placeholder"],
          id: "placeholder",
          listingType: _transactionType,
          providerId: "Placeholder",
          title: _title.text.trim(),
          description: _description.text.trim(),
          type: PropertyType.house,
          bedrooms: int.tryParse(_bedrooms.text.trim()),
          bathrooms: int.tryParse(_bathrooms.text.trim()), 
          price: int.parse(_price.text.trim()),
          city: _city.text.trim(), 
          area: _area.text.trim(),
          amenities: _selectedAmenities,
        );

        await publisher.publishHouse(
          context: context,
          property: property,
          compressedImages: _compressedImages,
          formkey: _formKey,
          statusNotifier: publishingNotifier
        );

    }catch(e){
      if (!mounted) return;
      Navigator.of(context).pop();
      SnackbarService.showFromException(e);
    }
  }

  @override
  void dispose() {
    publishingNotifier.dispose();
    _transType.dispose();
    _title.dispose();
    _price.dispose();
    _city.dispose();
    _area.dispose();
    _bedrooms.dispose();
    _bathrooms.dispose();
    _description.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surfaceContainerLowest,
      bottomNavigationBar: customWidgets.submitPost(validateForm, ref, context),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // PHOTOS SECTION
                
                ImagePickerSection(
                  maxImages: 8,
                  onImagesChanged: (images) {
                    setState(() {
                      _compressedImages = images;
                    });
                  },
                ),
            
                SizedBox(height: Appspacing.lg),
            
                // TRANSACTION TYPE
                customWidgets.buildCard(
                  context,
                  icon: Symbols.sell_rounded,
                  title: "Transaction type",
                  subtitle: "Is this property for sale or rent ?",
                  child: DropDownField(
                    onSelected: (value) {
                      setState(() {
                        _transactionType = value;
                      });
                    },
                    controller: _transType,)),
            
                  SizedBox(height: Appspacing.lg),
            
                // PROPERTY INFORMATION SECTION
                customWidgets.buildCard(
                  context,
                  icon: Symbols.home_rounded,
                  title: "Property Information",
                  subtitle: "Basic details about your property",
                  child: Column(
                    children: [
                      Appfield(controller: _title, label: "Title", prefixIcon: Symbols.title_rounded),
                      SizedBox(height: Appspacing.md),
                      Pricefield(controller: _price, label: _transactionType.name == "rent" ? "Monthly Rent (MWK)" : "Sale Price (MWK)"),
                      SizedBox(height: Appspacing.md),
                      DistrictField(controller: _city),
                      SizedBox(height: Appspacing.md),
                      Appfield(controller: _area, label: "Locality / Area", prefixIcon: Icons.location_on_outlined),
                    ],
                  ),
                ),
            
                SizedBox(height: Appspacing.lg),
            
                // PROPERTY DETAILS SECTION
                customWidgets.buildCard(
                  context,
                  icon: Symbols.bed_rounded,
                  title: "Property Details",
                  subtitle: "Room and space information",
                  child: Column(
                    children: [
                      CounterField(label: "Bedrooms", prefixIcon: Symbols.bed_rounded,controller:_bedrooms),
                      SizedBox(height: Appspacing.md),
                      CounterField(label: "Bathrooms", prefixIcon: Symbols.shower_rounded, controller: _bathrooms),
                    ],
                  ),
                ),
            
                SizedBox(height: Appspacing.lg),
            
                // AMENITIES SECTION
                customWidgets.buildCard(
                  context,
                  icon: Symbols.star_rounded,
                  title: "Amenities",
                  subtitle: "Select all that apply",
                  child: Wrap(
                    spacing: Appspacing.md,
                    runSpacing: Appspacing.md,
                    children: houseAmenities.map((amenity) => customWidgets.buildAmenity(
                      amenity,
                      _selectedAmenities.contains(amenity),
                      () {
                        setState(() {
                          if (_selectedAmenities.contains(amenity)) {
                            _selectedAmenities.remove(amenity);
                          } else {
                            _selectedAmenities.add(amenity);
                          }
                        });
                      },
                      context,
                    )).toList(),
                  ),
                ),
            
                SizedBox(height: Appspacing.lg),
            
                // DESCRIPTION SECTION
                customWidgets.buildCard(
                  context,
                  icon: Symbols.notes_rounded,
                  title: "Description",
                  subtitle: "Tell potential tenants more about the property",
                  child: Appfield(
                    controller: _description,
                    label: "Add more details about your property...",
                    isDescription: true,
                  ),
                ),
            
                SizedBox(height: Appspacing.lg),
              ],
            ),
          ),
        ),
      ),
    );
  }

}
