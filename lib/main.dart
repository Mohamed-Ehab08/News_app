import 'package:flutter/material.dart';
import 'package:news/provider/Theme_provider.dart';
import 'package:news/screens/home/home_screen.dart';
import 'package:news/screens/web_view.dart';
import 'package:news/utils/App_theme.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(ChangeNotifierProvider(
      create: (BuildContext context) { return ThemeProvider(); },
  child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<ThemeProvider>(context);
    return MaterialApp(
      title: 'news_app',
      debugShowCheckedModeBanner: false,
      initialRoute:  'homeScreen',
      routes:{
        'homeScreen' :(context) => HomeScreen(),
        'webView' :(context) => WebView(),
      },
      theme: AppTheme.LightTheme,
      darkTheme: AppTheme.DarkTheme,
      themeMode: themeProvider.AppTheme,
    );
  }
}

