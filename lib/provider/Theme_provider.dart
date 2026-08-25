import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier{

ThemeMode AppTheme = ThemeMode.light;

void ChangeTheme( ThemeMode newTheme){

  if(newTheme == AppTheme) return;
  AppTheme = newTheme;
  notifyListeners();
}
}