import 'package:flutter/material.dart';
import 'package:news/ABI/Api_manager.dart';
import 'package:news/ABI/news/News_response.dart';
import 'package:news/screens/home/category/news/news_list_view.dart';
import 'package:news/screens/home/widget/loading_widget.dart';
import 'package:news/screens/home/widget/main_error_widget.dart';

class NewsWidget extends StatefulWidget {
  String? SourceId;
   NewsWidget({super.key,required this.SourceId });

  @override
  State<NewsWidget> createState() => _NewsWidgetState();
}

class _NewsWidgetState extends State<NewsWidget> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<NewsResponse>(
        future: ApiManager.getNewsBySourceId(widget.SourceId??''),
        builder: (context, snapshot) {
          if(snapshot.connectionState==ConnectionState.waiting)return LoadingWidget();
          else if(snapshot.hasError) return MainErrorWidget(errorMessage: snapshot.error.toString(), func:() {
            ApiManager.getNewsBySourceId(widget.SourceId??'');
            setState(() {

            });
          }, );
          else if(!snapshot.hasData) return Text('No Data Found', style: Theme.of(context).textTheme.bodyLarge);
          else{
            return NewsListView(newsList: snapshot.data!.articles!);
          }
        },
    );
  }
}
