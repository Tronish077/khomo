import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khomo/features/properties/models/propertiesmodel.dart';
import 'package:khomo/features/properties/repository/properties_repo.dart';

class FeaturedNotifier extends AsyncNotifier<List<Propertiesmodel>>{
  final _propertiesRepo = PropertiesRepository();
  
  @override
  FutureOr<List<Propertiesmodel>> build()=> _propertiesRepo.getFeaturedListings();

  Future<void> refresh()async{
    ref.invalidateSelf();
    await future;
  }

}

final featuredListingsProvider = AsyncNotifierProvider<FeaturedNotifier,List<Propertiesmodel>>(
  FeaturedNotifier.new
);