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

class Landpost extends ConsumerStatefulWidget {
  const Landpost({super.key});

  @override
  ConsumerState<Landpost> createState() => _HousepostState();
}

class _HousepostState extends ConsumerState<Landpost> {
  final publisher = Publisher();
  final helpers = FunctionHelpers();

  final customWidgets = MinorWidgets();

  final publishingNotifier = ValueNotifier<String>("Uploading Photos...");
   final List<String> landAmenities = Amenities.landAmenities;
  

  final _formKey = GlobalKey<FormState>();

  List<File> _compressedImages = [];

  final ListingType _transactionType = ListingType.sale;
  LandSizeUnit landUnit = LandSizeUnit.sqFt;
  LandType landUsage = LandType.residential;
  final _title = TextEditingController();
  final _price = TextEditingController();
  final _city = TextEditingController();
  final _area = TextEditingController();
  final _size = TextEditingController();
  final _sizeUnit = TextEditingController();
  final _usage = TextEditingController();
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
          providerId: "Placeholder",
          listingType: _transactionType,
          title: _title.text.trim(),
          price: int.parse(_price.text.trim()),
          city: _city.text.trim(), 
          area: _area.text.trim(),
          // land metrics
          size: double.tryParse(_size.text.trim()),
          unit: landUnit,
          landType:landUsage,
          //
          description: _description.text.trim(),
          type: PropertyType.land,
          amenities: _selectedAmenities,
        );

        await publisher.publishLand(
          context: context,
          property: property,
          compressedImages: _compressedImages,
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
    publishingNotifier.dispose();
    _title.dispose();
    _price.dispose();
    _city.dispose();
    _area.dispose();
    _size.dispose();
    _sizeUnit.dispose();
    _description.dispose();
    _usage.dispose();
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
                  icon: Symbols.landscape_rounded,
                  title: "Land Details",
                  subtitle: "size and usage information",
                  child: Column(
                    spacing: Appspacing.md,
                    children: [
                      Row(
                        spacing: Appspacing.md,
                        children: [
                          //size
                          Expanded(
                            flex: 1,
                            child: 
                            CounterField(label: "Approx. Size", prefixIcon: Symbols.measuring_tape_rounded,controller:_size,isDecimal: true,)
                          ),  
                            //sizeUnit
                          Expanded(child: UnitDropdown(controller: _sizeUnit, onSelected:(LandSizeUnit value){
                              setState(() {
                                landUnit = value;
                              });
                            }))
                        ],
                      ),
                      //usage
                      LandUsageDropDown(controller:_usage , onSelected:(LandType type){
                        setState(() {
                          landUsage = type;
                        });
                      })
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
                    children: landAmenities.map((amenity) => customWidgets.buildAmenity(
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

