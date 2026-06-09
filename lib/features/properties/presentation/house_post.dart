import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:khomo/core/constants/amenities.dart';
import 'package:khomo/core/themes/appspacing.dart';
import 'package:khomo/core/utils/function_helpers.dart';
import 'package:khomo/core/utils/snackbarService.dart';
import 'package:khomo/features/properties/models/propertiesmodel.dart';
import 'package:khomo/features/properties/services/property_publisher.dart';
import 'package:khomo/features/properties/shared/widgets/minor_widgets.dart';
import 'package:khomo/shared/widgets/drop_downs.dart';
import 'package:khomo/shared/widgets/image_render.dart';
import 'package:khomo/shared/widgets/image_uploader.dart';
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

  final ImagePicker picker = ImagePicker();
  final _formKey = GlobalKey<FormState>();
  final maxImages = 8;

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

    try{
      //Push to db
      final property = Propertiesmodel(
          image_urls: ["placeholder"],
          id: "placeholder",
          listing_type: _transactionType,
          provider_id: "Placeholder",
          title: _title.text.trim(),
          description: _description.text.trim(),
          type: PropertyType.House,
          bedrooms: int.tryParse(_bedrooms.text.trim()),
          bathrooms: int.tryParse(_bathrooms.text.trim()), 
          price: int.parse(_price.text.trim()),
          city: _city.text.trim(), 
          area: _area.text.trim(),
          amenities: _selectedAmenities,
        );

        await publisher.publishHostel(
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

  Future onAddmore() async {
      int remainingLimit = maxImages - _compressedImages.length;
            
      if (remainingLimit == 1) {
        final newImage = await picker.pickImage(
          source: ImageSource.gallery,
          imageQuality: 80,
        );

        if(newImage ==  null) return;

        final newImageCompressed  =  await helper.compressImages([newImage]);

          setState(() {
            _compressedImages.addAll(newImageCompressed);
          });
  
      } else if (remainingLimit > 1) {
        final newImages = await picker.pickMultiImage(
          imageQuality: 80,
          limit: remainingLimit,
        );

            
        if (newImages.isNotEmpty) {
          final newCompressed = await helper.compressImages(newImages);
          setState(() {
            if (_compressedImages.length > maxImages) {
              _compressedImages = _compressedImages.take(maxImages).toList();
              SnackbarService.showInfo("You can only select a maximum of $maxImages images.");
            }else{
                _compressedImages.addAll(newCompressed);
            }
          });
        }
      }
    }

//FUNCTION helpper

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
                
                customWidgets.buildCard(
                  context,
                  icon: Symbols.photo_library_rounded,
                  title: "Photos",
                  subtitle: "Add 2–$maxImages photos of your property",
                  child: _compressedImages.isEmpty
                      ? GestureDetector(
                          onTap: () async {
                            final images = await picker.pickMultiImage(
                              imageQuality: 80,
                              limit: maxImages,
                            );
            
                            if (images.isNotEmpty) {
                              if (images.length > maxImages) {
                                SnackbarService.showInfo("You can only select a maximum of $maxImages images.");
                              }
                              if (images.length < 2) {
                                SnackbarService.showInfo("Select at least 2 or more images");
                                return;
                              }

                              final compressed = await helper.compressImages(images);

                              setState(() {
                                _compressedImages = compressed.take(maxImages).toList();
                              });
                            }
                          },
                          child: ImageUploader(),
                        )
                      : Column(
                        spacing: Appspacing.md,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("${_compressedImages.length} images added"),
                          ImageRender(
                              images: _compressedImages,
                              deletionFunc: (index) {
                                setState(() {
                                  _compressedImages.removeAt(index);
                                });
                              },
                              onAddMore: onAddmore,
                            ),
                        ],
                      ),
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
