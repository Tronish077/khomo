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
      final urls = <String>[];

      for (int i = 0; i < images.length; i++) {
        final image = images[i];

        final path = 'properties/$propertyId/${const Uuid().v4()}.jpg';

        await client.storage.from('property-images').upload(path, image);
        final url = client.storage.from('property-images').getPublicUrl(path);
        urls.add(url);
      }

      return urls;
      
    }catch(e){
      rethrow;
    }
  }

  Future<void> uploadPropertyDetails(Propertiesmodel property) async {
    final session = client.auth.currentSession;
    if(session == null) return;

    try{
      final user = session.user;
      final data = property.toJson();
      data['provider_id'] = user.id;
      data.removeWhere((key, value) => value == null);

      await client
        .from("properties")
        .insert(data);
        
    }catch(e){
      rethrow;
    }
  }

  Future<void> deletePropertyPhotos(String propertyId) async {
    final session = client.auth.currentSession;
    if(session == null) return;

    try{
      final files = await client.storage.from('property-images').list(path: 'properties/$propertyId');
      final paths = files.map((f) => 'properties/$propertyId/${f.name}').toList();
      if(paths.isNotEmpty){
        await client.storage.from('property-images').remove(paths);
      }
    }catch(e){
      // Silently ignore to not mask the original exception during a rollback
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