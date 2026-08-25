import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:news/ABI/Api_manager.dart';
import 'package:news/Model/category_model.dart';
import 'package:news/screens/home/category/source/category_details.dart';
import 'package:provider/provider.dart';

import '../../../provider/Theme_provider.dart';
import '../../../utils/App_colors.dart';
import '../../../utils/App_strings.dart';

class CategoryFragment extends StatelessWidget {
  final Function(CategoryModel)  func;
   CategoryFragment({super.key, required this.func});

  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<ThemeProvider>(context);
    var categorylist = CategoryModel.getCategories(themeProvider.AppTheme.isDark);


    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: width*0.04, vertical: height*0.02),
      child: Column(
        spacing: 8,
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Text(AppStrings.GoodMorning, style: Theme.of(context).textTheme.displayMedium,),
          Text(AppStrings.hometitle, style: Theme.of(context).textTheme.displayMedium,),
          Expanded(
              child:ListView.separated(
                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: () {
                         func(categorylist[index]);
                      },
                      child: Stack(
                        alignment: index%2==1?AlignmentGeometry.topLeft:AlignmentGeometry.topRight,
                        children: [ClipRRect(
                          borderRadius: BorderRadiusGeometry.circular(24),
                          clipBehavior: Clip.antiAlias,
                          child: Image.asset(categorylist[index].image),
                        ),
                          Padding(
                            padding:EdgeInsetsGeometry.symmetric(horizontal: width*0.04, vertical: height*0.04),
                            child: Column(

                              spacing: height*0.05,
                              children: [

                                Text(categorylist[index].title, style: Theme.of(context).textTheme.bodySmall,),

                                ElevatedButton(onPressed: (){
                                  func(categorylist[index]);
                                },

                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.lightGreyColor,
                                    padding: EdgeInsets.zero,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadiusGeometry.circular(84),
                                    ),

                                  )

                                    , child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                    textDirection: index%2==1?TextDirection.rtl:TextDirection.ltr,
                                    children: [
                                      Padding(
                                        padding: EdgeInsetsGeometry.symmetric(horizontal: width*0.02),
                                        child: Text('View All', style: Theme.of(context).textTheme.displayMedium,),
                                      ),
                                      FloatingActionButton(onPressed: (){
                                        func(categorylist[index]);
                                      },
                                        backgroundColor: Theme.of(context).dividerColor,
                                        shape: const CircleBorder(),

                                        child: Icon(index%2==1?Icons.arrow_back_ios_new:Icons.arrow_forward_ios,
                                          color: Theme.of(context).hintColor,)
                                        ,)
                                    ],
                                                              ),
                                )
                              ],
                            ),
                          )
                        ]
                      ),
                    );
                  },
                  separatorBuilder: (context, index) => SizedBox(height: height*0.02,),
                  itemCount: categorylist.length)
          ),
        ],
      ),
    );
  }
}
/*
Container(
                          padding:EdgeInsetsGeometry.symmetric(horizontal: width*0.02, vertical: height*0.01) ,
                          decoration: BoxDecoration(
                            color: AppColors.lightGreyColor,
                            borderRadius: BorderRadiusGeometry.circular(84),

                          ),
                          child: Row(
                            children: [
                              Text('View All', style: Theme.of(context).textTheme.displayMedium,),
                              FloatingActionButton(onPressed: (){},backgroundColor: Theme.of(context).dividerColor,
                                child: Icon(Icons.arrow_forward_ios,
                                  color: Theme.of(context).hintColor,)
                                ,)
                            ],
                          ),
                        )
 */