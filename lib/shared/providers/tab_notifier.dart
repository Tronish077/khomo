import 'package:flutter_riverpod/flutter_riverpod.dart';

class Tabnotifier extends Notifier<int>{
  @override
  build() => 0;

  void changeTab(int value){
    state = value;
  }

  void homeTab(){
    state = 0;
  }
}

final tabProvider = NotifierProvider<Tabnotifier,int>(
  Tabnotifier.new
);