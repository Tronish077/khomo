import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khomo/features/properties/models/propertiesmodel.dart';
import 'package:khomo/features/properties/repository/properties_repo.dart';

class PropertyNotifier extends AsyncNotifier<List<Propertiesmodel>>{
  static final propertyRepo = PropertiesRepository();

  @override
  Future<List<Propertiesmodel>> build() => propertyRepo.getAllProperties();

  Future<void> refresh()async{
    ref.invalidateSelf();
    await future;
  }
}

final propertyProvider = AsyncNotifierProvider<PropertyNotifier,List<Propertiesmodel>>( 
  PropertyNotifier.new
);
