import 'package:e_commerce/features/ui/pages/home/tabs/cubit/home_screen_states.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../favorite_tab/favorite_tab.dart';
import '../home_tab/home_tab.dart';
import '../product_tab/product_tab.dart';
import '../user_tab/user_tab.dart';

class HomeScreenViewModel extends Cubit<HomeStates>{
  HomeScreenViewModel() :super(HomeInitialStates());
  int indexSelected = 0;
  List<Widget> tabs = [
    HomeTab(),
    ProductTab(),
    FavoriteTab(),
    UserTab()];
  void bottomNavOnTab(int index){
    indexSelected =index;
    emit(HomeChangeSelectedIndexStates());
  }
}