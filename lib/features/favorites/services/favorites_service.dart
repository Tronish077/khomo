import 'package:khomo/features/favorites/models/favoritesmodel.dart';
import 'package:supabase_flutter/supabase_flutter.dart';


/// FAVORITES DELETION ISSUE
class FavoritesService {
  final client = Supabase.instance.client;

  Future<void> save(Favoritesmodel item)async{
    final session = client.auth.currentSession;

    if(session == null) return;

    try{
      final user = session.user;
      await client
        .from("favorites")
        .insert({
          "user_id":user.id,
          "property_id":item.property_id
        });
    }catch(e){  
      rethrow;
    }
  }

  Future<List<Map<String,dynamic>>> getAllSaves()async{
    final session = client.auth.currentSession;

    if(session == null) return [];

    try{
      final user = session.user;
      return await client
        .from('favorites')
        .select('properties(*)')
        .eq('user_id', user.id)
        .order('created_at', ascending: false);

    }catch(e){
      rethrow;
    }
  }

  Future<void> unsave(Favoritesmodel item)async{
    final session = client.auth.currentSession;

    if(session == null) return;

    try{
      final user = session.user;
      await client
        .from("favorites")
        .delete()
        .eq("user_id", user.id)
        .eq("property_id",item.property_id);

    }catch(e){  
      rethrow;
    }
  }


}