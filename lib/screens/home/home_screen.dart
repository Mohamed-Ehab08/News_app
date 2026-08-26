import 'package:flutter/material.dart';
import 'package:news/Model/category_model.dart';
import 'package:news/screens/home/Category_Fragment/category_fragment.dart';
import 'package:news/screens/home/category/news/news_widget.dart';
import 'package:news/screens/home/category/source/category_details.dart';
import 'package:news/screens/home/drawer/Home_drawer.dart';
import 'package:news/utils/App_strings.dart';
import 'package:provider/provider.dart';

import '../../provider/Theme_provider.dart';

class HomeScreen extends StatefulWidget {
   HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isSearch =  false;

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    var themeProvider = Provider.of<ThemeProvider>(context);
    return Scaffold(

      appBar: !isSearch?AppBar(
        centerTitle: true,
        title: Text(categoryModel==null?AppStrings.home: categoryModel!.title, style:Theme.of(context).textTheme.displayLarge ,),
        actions: [
          IconButton(onPressed: (){
            isSearch = true;
            setState(() {

            });
          }, icon: Icon(Icons.search, color: Theme.of(context).hintColor,))
        ],
      )
          : AppBar(
        title:  Padding(
          padding:EdgeInsetsGeometry.symmetric(horizontal: width*0.02, vertical: height*0.01),
          child: TextField(

            decoration: InputDecoration(
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(
                        color: Theme.of(context).hintColor,
                        width: 2
                    )
                ),
                enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(
                        color: Theme.of(context).hintColor,
                        width: 2
                    )
                ),
                focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(
                        color: Theme.of(context).hintColor,
                        width: 2
                    )
                ),
                prefixIcon:  Icon(Icons.search, color: Theme.of(context).hintColor,),
                suffixIcon: IconButton(onPressed: (){

                  isSearch = false;
                  setState(() {

                  });
                }, icon: Icon(Icons.close, color: Theme.of(context).hintColor,)),
                hintText: 'Search',
                hintStyle: Theme.of(context).textTheme.displayLarge

            ),
            cursorColor: Theme.of(context).hintColor,
            style: Theme.of(context).textTheme.displayLarge,
            onChanged: (value) {
            getNewsBySearch(value.isNotEmpty?value:'');
            },


          ),
        ),
      ),
      drawer: !isSearch?HomeDrawer(function: onDrawerclick,):null,
      body: !isSearch?categoryModel==null?CategoryFragment(func: onCategoryclick,):
      CategoryDetails(id: categoryModel!.id):_body ,
      //body: CategoryDetails(),
    );
  }
  CategoryModel? categoryModel;
  void onCategoryclick(CategoryModel category){

    categoryModel = category;
    setState(() {

    });
  }
  void onDrawerclick(){

    categoryModel = null;
    Navigator.pop(context);
    setState(() {

    });
  }
  NewsWidget? _body = null;

  void getNewsBySearch(String Search){
    _body= Search!='' ?NewsWidget(SourceId: '', isSearch: true, SourceSearch: Search,): null;
    setState(() {

    });
  }
}
