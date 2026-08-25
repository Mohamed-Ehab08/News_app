import 'package:flutter/material.dart';

class NewsProvider extends ChangeNotifier{

  static String NewsUrl = '';

  void ChangeUrl( String url){

    if(NewsUrl == url) return;
    NewsUrl = url;
    notifyListeners();
  }
}