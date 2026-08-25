import 'package:flutter/material.dart';
import 'package:news/ABI/modal/Sources.dart';
import 'package:news/screens/home/category/news/news_widget.dart';
import 'package:news/screens/home/category/source/source_text.dart';

class SourceWidget extends StatefulWidget {
  List<Sources> sourceList ;

   SourceWidget({super.key, required this.sourceList});

  @override
  State<SourceWidget> createState() => _SourceWidgetState();
}

class _SourceWidgetState extends State<SourceWidget> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(length: widget.sourceList.length,
        child: Column(
          children: [
            TabBar(tabs: widget.sourceList.map((source){
              return SourceText(name: source.name??'', isSelected: selectedIndex==widget.sourceList.indexOf(source));
            }).toList(),
              isScrollable: true,
              dividerColor: Colors.transparent,
              indicatorColor: Theme.of(context).hintColor,
              tabAlignment: TabAlignment.start,
              onTap: (value) {
                selectedIndex = value;

                setState(() {

                });
              },

            ),
    NewsWidget(SourceId: widget.sourceList[selectedIndex].id!)
          ],
        ));
  }
}
