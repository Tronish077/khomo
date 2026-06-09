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
  

  final ImagePicker picker = ImagePicker();
  final _formKey = GlobalKey<FormState>();
  final maxImages = 8;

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

    try{
      //Push to db
      final property = Propertiesmodel(
          image_urls: ["placeholder"],
          id: "placeholder",
          provider_id: "Placeholder",
          listing_type: _transactionType,
          title: _title.text.trim(),
          price: int.parse(_price.text.trim()),
          city: _city.text.trim(), 
          area: _area.text.trim(),
          // land metrics
          size: double.tryParse(_size.text.trim()),
          unit: landUnit,
          land_type:landUsage,
          //
          description: _description.text.trim(),
          type: PropertyType.Land,
          amenities: _selectedAmenities,
        );

        await publisher.publishLand(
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

        final newImageCompressed  =  await helpers.compressImages([newImage]);

          setState(() {
            _compressedImages.addAll(newImageCompressed);
          });
  
      } else if (remainingLimit > 1) {
        final newImages = await picker.pickMultiImage(
          imageQuality: 80,
          limit: remainingLimit,
        );

            
        if (newImages.isNotEmpty) {
          final newCompressed = await helpers.compressImages(newImages);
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

                              final compressed = await helpers.compressImages(images);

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

