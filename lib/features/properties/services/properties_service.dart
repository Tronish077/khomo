import 'dart:io';

import 'package:khomo/features/properties/models/propertiesmodel.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

class PropertiesService {
  final client = Supabase.instance.client;

  Future<List<String>> getPhotoUrls(List<File> images,String propertyId)async{
    final session = client.auth.currentSession;
    if(session == null) return [];

    try{
      final uploadFutures = <Future<String>>[];

      for (int i = 0; i < images.length; i++) {
        final image = images[i];

        final path = 'properties/$propertyId/${const Uuid().v4()}.jpg';

        uploadFutures.add(
          client.storage
              .from('property-images')
              .upload(path, image)
              .then((_) => client.storage
                  .from('property-images')
                  .getPublicUrl(path)),
        );
      }

      final urls = await Future.wait(uploadFutures);
      return urls;
      
    }catch(e){
      rethrow;
    }
  }

  Future<void> uploadHouseDetails(Propertiesmodel property)async{
    final session = client.auth.currentSession;
    if(session == null) return;

    try{
      final user = session.user;

      await client
        .from("properties")
        .insert({
          "image_urls":property.image_urls,
          "id":property.id,
          "provider_id":user.id,
          "listing_type":property.listing_type.name,
          "title":property.title,
          "description":property.description,
          "type":property.type.name,
          "price":property.price,
          "city":property.city,
          "area":property.area,
          "bedrooms":property.bedrooms,
          "bathrooms":property.bathrooms,
          "amenities":property.amenities
        });
        
    }catch(e){
      rethrow;
    }

  }
  
  Future<void> uploadQuarterDetails(Propertiesmodel property)async{
    final session = client.auth.currentSession;
    if(session == null) return;

    try{
      final user = session.user;

      await client
        .from("properties")
        .insert({
          "image_urls":property.image_urls,
          "id":property.id,
          "provider_id":user.id,
          "listing_type":property.listing_type.name,
          "title":property.title,
          "description":property.description,
          "type":property.type.name,
          "price":property.price,
          "city":property.city,
          "area":property.area,
          "rooms":property.rooms,
          "bedrooms":property.bedrooms,
          "bathrooms":property.bathrooms,
          "amenities":property.amenities
        });
        
    }catch(e){
      rethrow;
    }

  }

  Future<void> uploadHostelDetails(Propertiesmodel property)async{
    final session = client.auth.currentSession;
    if(session == null) return;

    try{
      final user = session.user;

      await client
        .from("properties")
        .insert({
          "image_urls":property.image_urls,
          "id":property.id,
          "provider_id":user.id,
          "listing_type":property.listing_type.name,
          "title":property.title,
          "description":property.description,
          "type":property.type.name,
          "price":property.price,
          "city":property.city,
          "area":property.area,
          "room_capacity":property.room_capacity,
          "rooms":property.rooms,
          "bathrooms":property.bathrooms,
          "amenities":property.amenities
        });
        
    }catch(e){
      rethrow;
    }

  }

  Future<void> uploadLandDetails(Propertiesmodel property)async{
    final session = client.auth.currentSession;
    if(session == null) return;

    try{
      final user = session.user;

      await client
        .from("properties")
        .insert({
          "image_urls":property.image_urls,
          "id":property.id,
          "provider_id":user.id,
          "listing_type":property.listing_type.name,
          "title":property.title,
          "description":property.description,
          "type":property.type.name,
          "price":property.price,
          "city":property.city,
          "area":property.area,
          "size":property.size,
          "unit":property.unit?.name,
          "land_type":property.land_type?.name,
          "amenities":property.amenities
        });
        
    }catch(e){
      rethrow;
    }

  }

  Future<List<Map<String,dynamic>>> getFeaturedListings()async{
    final session = client.auth.currentSession;

    if(session == null) return [];

    try{
      final res = client
        .from("properties")
        .select()
        .eq("featured", true)
        .order('created_at', ascending: false)
        .limit(10);

      return res;

    }catch(e){
      rethrow;
    }
  }

  Future<List<Map<String,dynamic>>> getAllProperties()async{
    final session = client.auth.currentSession;

    if(session == null) return [];

    try{
      final res = client
        .from("properties")
        .select()
        .order('created_at', ascending: false);

      return res;

    }catch(e){
      rethrow;
    }
  }
}