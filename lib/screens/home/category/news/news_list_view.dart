import 'package:flutter/material.dart';
import 'package:news/screens/home/category/news/news_design.dart';

import '../../../../ABI/news/News.dart';

class NewsListView extends StatelessWidget {
  List<News> newsList;
   NewsListView({super.key, required this.newsList});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Expanded(
      child: newsList.isNotEmpty?ListView.builder(
          itemBuilder:(context, index) =>  NewsDesign(news: newsList[index]),
          itemCount: newsList.length): Center(child: Text('No data found', style: Theme.of(context).textTheme.displayLarge,)),
    );
  }
}
