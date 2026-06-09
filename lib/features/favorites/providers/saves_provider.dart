import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khomo/features/properties/models/propertiesmodel.dart';
import 'package:khomo/features/properties/repository/properties_repo.dart';

class SavesNotifier extends AsyncNotifier<List<Propertiesmodel>>{
  final _propertyRepo = PropertiesRepository();
  @override
  FutureOr<List<Propertiesmodel>> build()=>_propertyRepo.getFeaturedListings();

  Future<void> refresh()async{
    ref.invalidateSelf();
    await future;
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

}

final savesProvider = AsyncNotifierProvider<SavesNotifier,List<Propertiesmodel>>(
  SavesNotifier.new
);