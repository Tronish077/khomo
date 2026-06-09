import 'dart:io';

import 'package:khomo/core/utils/errorHandler.dart';
import 'package:khomo/features/properties/models/propertiesmodel.dart';
import 'package:khomo/features/properties/services/properties_service.dart';

class PropertiesRepository{
  final _propertiesService = PropertiesService();

  Future<List<String>> uploadPhotos(List<File>images,String propertyId)async{
    try{
      final urls  = await _propertiesService.getPhotoUrls(images, propertyId);
      return urls;
    }catch(e){
      ErrorHandler.handle(e);
      rethrow;
    }
  }

  Future<void> uploadHouseDetails(Propertiesmodel property)async{
      try{
        await _propertiesService.uploadHouseDetails(property);
      }catch(e){
        ErrorHandler.handle(e);
        rethrow;
      }
  }

  Future<void> uploadQuarterDetails(Propertiesmodel property)async{
      try{
        await _propertiesService.uploadQuarterDetails(property);
      }catch(e){
        ErrorHandler.handle(e);
        rethrow;
      }
  }

  Future<void> uploadHostelDetails(Propertiesmodel property)async{
      try{
        await _propertiesService.uploadHostelDetails(property);
      }catch(e){
        ErrorHandler.handle(e);
        rethrow;
      }
  }

  Future<void> uploadLandDetails(Propertiesmodel property)async{
      try{
        await _propertiesService.uploadLandDetails(property);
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