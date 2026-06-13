import 'dart:io';

import 'package:flutter/material.dart';
import 'package:khomo/core/utils/error_handler.dart';
import 'package:khomo/features/properties/models/propertiesmodel.dart';
import 'package:khomo/features/properties/services/properties_service.dart';

class PropertiesRepository{
  final _propertiesService = PropertiesService();

  Future<List<String>> uploadPhotos(List<File>images,String propertyId)async{
    try{
      
      for (final file in images) {
      debugPrint(
        'Before publish: ${file.path} -> ${await file.exists()}',
      );
    }
      final urls  = await _propertiesService.getPhotoUrls(images, propertyId);
      return urls;
    }catch(e){
      ErrorHandler.handle(e);
      rethrow;
    }
  }

  Future<void> uploadPropertyDetails(Propertiesmodel property)async{
      try{
        await _propertiesService.uploadPropertyDetails(property);
      }catch(e){
        ErrorHandler.handle(e);
        rethrow;
      }
  }

  Future<void> deletePropertyPhotos(String propertyId)async{
      try{
        await _propertiesService.deletePropertyPhotos(propertyId);
      }catch(e){
        ErrorHandler.handle(e);
        rethrow;
      }
  }

  //getting featured data
  Future<List<Propertiesmodel>> getFeaturedListings()async{
    try{
      final raw =  await _propertiesService.getFeaturedListings();
      final listings =  raw.map((e) => Propertiesmodel.fromJson(e)).toList();
      return listings;
    }catch(e){
      ErrorHandler.handle(e);
      rethrow;
    } 
  }
  
  //getting all properties
  Future<List<Propertiesmodel>> getAllProperties()async{
    try{
      final raw =  await _propertiesService.getAllProperties();
      final listings =  raw.map((e) => Propertiesmodel.fromJson(e)).toList();
      return listings;
    }catch(e){
      ErrorHandler.handle(e);
      rethrow;
    }
  }
}