import 'package:flutter/material.dart';
import 'package:news/ABI/Api_manager.dart';
import 'package:news/screens/home/category/source/source_widget.dart';
import 'package:news/screens/home/widget/loading_widget.dart';
import 'package:news/screens/home/widget/main_error_widget.dart';
import 'package:news/utils/App_styles.dart';

import '../../../../ABI/modal/Source_response.dart';
import '../../../../ABI/modal/Sources.dart';

class CategoryDetails extends StatefulWidget {
  String id;

   CategoryDetails({super.key, required this.id});

  @override
  State<CategoryDetails> createState() => _CategoryDetailsState();
}

class _CategoryDetailsState extends State<CategoryDetails> {
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: FutureBuilder<SourceResponse>(
          future: ApiManager.getSource(widget.id)
          , builder: (context, snapshot) {
            if(snapshot.connectionState == ConnectionState.waiting) return LoadingWidget();
            else if(snapshot.hasError)
              return MainErrorWidget(errorMessage: snapshot.error.toString(),
                  func: (){
                ApiManager.getSource(widget.id);
                setState(() {

                });
                  });
            else if(!snapshot.hasData) return Text('No data found');
            else {
              var sourceList = snapshot.data!.sources;
              return SourceWidget(sourceList: sourceList!);
            }

      },),
    );
  }
}
