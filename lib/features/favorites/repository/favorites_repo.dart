import 'package:khomo/core/utils/error_handler.dart';
import 'package:khomo/features/favorites/models/favoritesmodel.dart';
import 'package:khomo/features/favorites/services/favorites_service.dart';
import 'package:khomo/features/properties/models/propertiesmodel.dart';

class FavoritesRepository{
  final _favoritesService = FavoritesService();

  Future<List<Propertiesmodel>> getAllSaves()async{
    try{
      final raw = await _favoritesService.getAllSaves();
      final saves = raw.map((save)=>Propertiesmodel.fromJson((save["properties"]))).toList();

      return saves;
      
    }catch(e){
      ErrorHandler.handle(e);
      rethrow;
    }
  }

  Future<void> save(Favoritesmodel item)async{
    try{
      await _favoritesService.save(item);
    }catch(e){  
      ErrorHandler.handle(e);
      rethrow;
    }
  }

  Future<void> unsave(Favoritesmodel item)async{
    try{
      await _favoritesService.unsave(item);
    }catch(e){
      ErrorHandler.handle(e);
      rethrow;
    }
  }
}