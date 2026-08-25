import 'package:flutter/material.dart';
import 'package:news/Model/category_model.dart';
import 'package:news/screens/home/Category_Fragment/category_fragment.dart';
import 'package:news/screens/home/category/source/category_details.dart';
import 'package:news/screens/home/drawer/Home_drawer.dart';
import 'package:news/utils/App_strings.dart';
import 'package:provider/provider.dart';

import '../../provider/Theme_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    var themeProvider = Provider.of<ThemeProvider>(context);
    return Scaffold(

      appBar: AppBar(
        centerTitle: true,
        //leading: IconButton(onPressed: (){}, icon: Icon(Icons.menu, color: Theme.of(context).hintColor)),
        title: Text(categoryModel==null?AppStrings.home: categoryModel!.title, style:Theme.of(context).textTheme.displayLarge ,),
        actions: [
          IconButton(onPressed: (){}, icon: Icon(Icons.search, color: Theme.of(context).hintColor,))
        ],
      ),
      drawer: HomeDrawer(function: onDrawerclick,),
      body: categoryModel==null?CategoryFragment(func: onCategoryclick,):
      CategoryDetails(id: categoryModel!.id),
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
}
