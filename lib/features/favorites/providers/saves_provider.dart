import 'dart:async';

import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khomo/features/auth/providers/authstate_provider.dart';
import 'package:khomo/features/favorites/models/favoritesmodel.dart';
import 'package:khomo/features/favorites/repository/favorites_repo.dart';
import 'package:khomo/features/properties/models/propertiesmodel.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SavesNotifier extends AsyncNotifier<List<Propertiesmodel>>{
  final _favoritesRepo = FavoritesRepository();
  final client = Supabase.instance.client;

  @override
  FutureOr<List<Propertiesmodel>> build(){
    ref.watch(authStateprovider.future);
    final session = Supabase.instance.client.auth.currentUser;

    if(session == null){
      return [];
    }
    return _favoritesRepo.getAllSaves();
  }

  Future<void> refresh()async{
    ref.invalidateSelf();
    await future;
  }

  Future<String> toggleSave(Propertiesmodel property) async{
    final current = state.value ?? [];

    final exists = current.any((p) => p.id == property.id);

    if (exists) {
      return await unsaveDb(property.id, property);
    } else {
      return await saveToDb(property.id, property);
    }
  }

  void addSave(Propertiesmodel property){
    state = AsyncData([
      property,
      ...(state.value??[])
    ]);
  }

  void removeSave(String propertyId) {
  final current = state.value ?? [];

  state = AsyncData(
    current.where((p) => p.id != propertyId).toList(),
  );
}

  Future<String> saveToDb(String propertyId,Propertiesmodel property)async{
    final session = client.auth.currentSession;
      if(session == null) return "";
      try{
        final user = session.user;

        final item = Favoritesmodel(
          user_id: user.id, 
          property_id: propertyId,
        );
        addSave(property);
        await _favoritesRepo.save(item);
        return "Saved successfully";
      }catch(e){
        debugPrint("Error: $e");
        removeSave(propertyId);
        return "Failed to add save";
      }
    }

  Future<String> unsaveDb(String propertyId,Propertiesmodel property)async{
    final session = client.auth.currentSession;
      if(session == null) return "";
      try{
        final user = session.user;

        final item = Favoritesmodel(
          user_id: user.id, 
          property_id: propertyId,
        );
        removeSave(propertyId);
        await _favoritesRepo.unsave(item);
        return "Removed item from saves";
      }catch(e){
        addSave(property);
        return "Failed to remove save.";
      }
    }

}

final savesProvider = AsyncNotifierProvider<SavesNotifier,List<Propertiesmodel>>(
  SavesNotifier.new
);