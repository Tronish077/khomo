import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:khomo/core/utils/snackbar_service.dart';
import 'package:khomo/features/properties/models/propertiesmodel.dart';
import 'package:khomo/features/properties/repository/properties_repo.dart';
import 'package:khomo/features/properties/shared/widgets/upload_overlay.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

class Publisher{
  final _propertyRepo = PropertiesRepository();

  Future<void> publishHouse({
      required BuildContext context,
      required Propertiesmodel property,
      required List<File> compressedImages,
      required GlobalKey<FormState> formkey,
      required ValueNotifier<String> statusNotifier
    }) async {
      final session = Supabase.instance.client.auth.currentSession;
      if(session == null) return;

      if (compressedImages.length < 2 || compressedImages.isEmpty) {
        SnackbarService.showError(
          "Add at least 2 images",
        );
        return;
      }

      if (!formkey.currentState!.validate()) {
        return;
      }

      final propertyId = const Uuid().v4();
      final user = session.user;

      statusNotifier.value = "Uploading Photos...";

      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => UploadOverlay(
          statusNotifier: statusNotifier,
        ),
      );

      try{
        //upload Photos
        final urls = await _propertyRepo.uploadPhotos(compressedImages, propertyId);

        try {
          // Push to db
          final house = Propertiesmodel(
              imageUrls: urls,
              id: propertyId,
              listingType: property.listingType,
              providerId: user.id,
              title: property.title,
              description: property.description,
              type: property.type,
              bedrooms: property.bedrooms,
              bathrooms: property.bathrooms, 
              price: property.price,
              city: property.city, 
              area: property.area,
              amenities: property.amenities,
            );

            statusNotifier.value = "Saving details...";
            // upload House
            await _propertyRepo.uploadPropertyDetails(house);
            statusNotifier.value = "Success";
            await Future.delayed(const Duration(seconds: 1));        

          if (!context.mounted) return;
          Navigator.of(context).pop(); // pop dialog
          context.go('/');
        } catch (e) {
          await _propertyRepo.deletePropertyPhotos(propertyId);
          rethrow;
        }

        return;

      }catch(e){
        if (context.mounted) {
           Navigator.of(context).pop(); // ensure dialog pops on error
        }
        rethrow;
      }
  }
  
  Future<void> publishQuarters({
      required BuildContext context,
      required Propertiesmodel property,
      required List<File> compressedImages,
      required ValueNotifier<String> statusNotifier
    }) async {
      final session = Supabase.instance.client.auth.currentSession;
      if(session == null) return;

      if (compressedImages.length < 2) {
        SnackbarService.showError(
          "Add at least 2 images",
        );
        return;
      }

      final propertyId = const Uuid().v4();
      final user = session.user;

      statusNotifier.value = "Uploading Photos...";

      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => UploadOverlay(
          statusNotifier: statusNotifier,
        ),
      );

      try{
        //upload Photos
        final urls = await _propertyRepo.uploadPhotos(compressedImages, propertyId);

        try {
          //Push to db
          final quarters = Propertiesmodel(
              imageUrls: urls,
              id: propertyId,
              listingType: property.listingType,
              providerId: user.id,
              title: property.title,
              description: property.description,
              type: property.type,
              bedrooms: property.bedrooms,
              bathrooms: property.bathrooms, 
              rooms: property.roomCapacity,
              price: property.price,
              city: property.city, 
              area: property.area,
              amenities: property.amenities,
            );

            statusNotifier.value = "Saving details...";
            //upload Quarters
            await _propertyRepo.uploadPropertyDetails(quarters);
            statusNotifier.value = "Success";
            await Future.delayed(const Duration(seconds: 1));        

          if (!context.mounted) return;
          Navigator.of(context).pop();
          context.go('/');
        } catch (e) {
          await _propertyRepo.deletePropertyPhotos(propertyId);
          rethrow;
        }

        return;

      }catch(e){
        if (context.mounted) {
           Navigator.of(context).pop(); // ensure dialog pops on error
        }
        rethrow;
      }
  }

  Future<void> publishHostel({
      required BuildContext context,
      required Propertiesmodel property,
      required List<File> compressedImages,
      required ValueNotifier<String> statusNotifier
    }) async {
      final session = Supabase.instance.client.auth.currentSession;
      if(session == null) return;

      if (compressedImages.length < 2) {
        SnackbarService.showError(
          "Add at least 2 images",
        );
        return;
      }


      final propertyId = const Uuid().v4();
      final user = session.user;

      statusNotifier.value = "Uploading Photos...";

      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => UploadOverlay(
          statusNotifier: statusNotifier,
        ),
      );

      try{
        //upload Photos
        final urls = await _propertyRepo.uploadPhotos(compressedImages, propertyId);

        try {
          //Push to db
          final house = Propertiesmodel(
              imageUrls: urls,
              id: propertyId,
              listingType: property.listingType,
              providerId: user.id,
              title: property.title,
              description: property.description,
              type: property.type,
              bathrooms: property.bathrooms, 
              price: property.price,
              city: property.city, 
              area: property.area,
              rooms: property.rooms,
              roomCapacity: property.roomCapacity,
              amenities: property.amenities,
            );

            statusNotifier.value = "Saving details...";
            //upload Hostel
            await _propertyRepo.uploadPropertyDetails(house);
            statusNotifier.value = "Success";
            await Future.delayed(const Duration(seconds: 1));        

          if (!context.mounted) return;
          Navigator.of(context).pop();
          context.go('/');
        } catch (e) {
          await _propertyRepo.deletePropertyPhotos(propertyId);
          rethrow;
        }

        return;

      }catch(e){
        if (context.mounted) {
           Navigator.of(context).pop(); // ensure dialog pops on error
        }
        rethrow;
      }
  }

  Future<void> publishLand({
      required BuildContext context,
      required Propertiesmodel property,
      required List<File> compressedImages,
      required ValueNotifier<String> statusNotifier
    }) async {
      final session = Supabase.instance.client.auth.currentSession;
      if(session == null) return;

      if (compressedImages.length < 2) {
        SnackbarService.showError(
          "Add at least 2 images",
        );
        return;
      }


      final propertyId = const Uuid().v4();
      final user = session.user;

      statusNotifier.value = "Uploading Photos...";

      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => UploadOverlay(
          statusNotifier: statusNotifier,
        ),
      );

      try{
        //upload Photos
        final urls = await _propertyRepo.uploadPhotos(compressedImages, propertyId);

        try {
          //Push to db
          final house = Propertiesmodel(
              imageUrls: urls,
              id: propertyId,
              listingType: property.listingType,
              providerId: user.id,
              title: property.title,
              description: property.description,
              type: property.type,
              price: property.price,
              city: property.city, 
              area: property.area,
              size: property.size,
              unit: property.unit,
              landType: property.landType,
              amenities: property.amenities,
            );

            statusNotifier.value = "Saving details...";
            //upload Land
            await _propertyRepo.uploadPropertyDetails(house);
            statusNotifier.value = "Success";
            await Future.delayed(const Duration(seconds: 1));        

          if (!context.mounted) return;
          Navigator.of(context).pop();
          context.go('/');
        } catch (e) {
          await _propertyRepo.deletePropertyPhotos(propertyId);
          rethrow;
        }

        return;

      }catch(e){
        if (context.mounted) {
           Navigator.of(context).pop(); // ensure dialog pops on error
        }
        rethrow;
      }
  }

}
