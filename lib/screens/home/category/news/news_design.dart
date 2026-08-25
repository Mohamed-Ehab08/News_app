import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:news/ABI/news/News.dart';
import 'package:news/provider/News_provider.dart';
import 'package:news/screens/home/widget/custom_news_image.dart';
import 'package:news/screens/home/widget/loading_widget.dart';
import 'package:news/screens/web_view.dart';
import 'package:news/utils/App_styles.dart';
import 'package:provider/provider.dart';
import 'package:webview_flutter/webview_flutter.dart';

class NewsDesign extends StatefulWidget {
   News news ;
   NewsDesign({super.key, required this.news});

  @override
  State<NewsDesign> createState() => _NewsDesignState();
}

class _NewsDesignState extends State<NewsDesign> {
  late var controller;
  @override
  

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    //var UrlProvider = Provider.of<NewsProvider>(context);

    return ChangeNotifierProvider(
      create: (BuildContext context) { return NewsProvider(); },
      child: InkWell(
        onTap: () => showModalBottomSheet(
          backgroundColor: Theme.of(context).hintColor,
            context: context,
            builder: (context) => Padding(
              padding:  EdgeInsetsGeometry.symmetric(horizontal: width*0.02, vertical: height*0.01),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 14,
                mainAxisSize: MainAxisSize.min,
                children: [
                  CustomNewsImage(image: widget.news.urlToImage),
                  SizedBox(
                    width: width,
                    child: Text(
                      widget.news.content??'',style: Theme.of(context).textTheme.displaySmall, ),
                  ),
                  ElevatedButton(onPressed: (){
                    NewsProvider.NewsUrl= widget.news.url!;

                    Navigator.push(
                        context,
                        MaterialPageRoute(builder:  (context) => WebView(),
                        ));
                  },

                      style: ElevatedButton.styleFrom(
                          fixedSize:  Size(width, height*0.06),
                        padding:EdgeInsetsGeometry.symmetric(horizontal: width*0.02) ,
                        backgroundColor: Theme.of(context).dividerColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(16)
                        ),

                      ),
                      child: Text('View Full Article', style: Theme.of(context).textTheme.bodyLarge,))

                ],
              ),
            ),
        ),
        child: Container(
          margin: EdgeInsetsGeometry.symmetric(horizontal: width*0.04, vertical: height*0.01),
          padding: EdgeInsetsGeometry.symmetric(vertical:height*0.02, horizontal: width*0.04 ),
          decoration: BoxDecoration(
            border: BoxBorder.all(
              color: Theme.of(context).hintColor,
              width: 2
            ),
            borderRadius: BorderRadiusGeometry.circular(16),

          ),
          //height: height*0.4,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              CustomNewsImage(image: widget.news.urlToImage),

              widget.news.title!=null?Text(widget.news.title!, style: Theme.of(context).textTheme.bodyLarge,):LoadingWidget(),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(child: Text('By : ${widget.news.author??''}', style: AppStyles.lightGrey12medium,)),
                  Spacer(),
                  Text(DateFormat("dd/MM/yyyy").format(DateTime.parse(widget.news.publishedAt??'')), style: AppStyles.lightGrey12medium,)

                ],
              )

            ],
          ),

        ),
      ),
    );
  }
}
