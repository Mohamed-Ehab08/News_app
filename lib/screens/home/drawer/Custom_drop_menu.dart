import 'package:flutter/material.dart';
import 'package:news/utils/App_colors.dart';
import 'package:news/utils/App_styles.dart';
import 'package:provider/provider.dart';

import '../../../provider/Theme_provider.dart';

class CustomDropMenu extends StatelessWidget {
  String title;
   CustomDropMenu({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    var themeProvider = Provider.of<ThemeProvider>(context);

    return Container(
      //height:height*0.07 ,
      padding: EdgeInsetsGeometry.symmetric(horizontal: width*0.04, vertical: height*0.01),
      decoration: BoxDecoration(
        border: BoxBorder.all(
          color: AppColors.WhiteColor,
          width: 2
        ),
        borderRadius: BorderRadiusGeometry.circular(16),

      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: AppStyles.white24bold,),
          IconButton(onPressed: () {
            showModalBottomSheet(backgroundColor: AppColors.BlackColor,context: context, builder: (context) {
              return Padding(
                padding: EdgeInsetsGeometry.symmetric(horizontal: width*0.04, vertical: height*0.02),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: .stretch,
                  spacing: height*0.02,
                  children: [
                    Container(
                padding: EdgeInsetsGeometry.symmetric(horizontal: width*0.04, vertical: height*0.02),
                      decoration:BoxDecoration(
                        border: BoxBorder.all(
                            color: themeProvider.AppTheme.isDark?AppColors.WhiteColor:Colors.transparent,
                            width: 2
                        ),
                        borderRadius: BorderRadiusGeometry.circular(16),

                      ),
                      child: InkWell(
                      onTap: () => themeProvider.ChangeTheme(ThemeMode.dark)
                      ,child: Text('Dark Mode', style:AppStyles.white20medium ,)),
                    ),
                    Container(
                      padding: EdgeInsetsGeometry.symmetric(horizontal: width*0.04, vertical: height*0.02)
                      ,decoration:BoxDecoration(
                        border: BoxBorder.all(
                            color: themeProvider.AppTheme.isLight?AppColors.WhiteColor:Colors.transparent,
                            width: 2
                        ),
                        borderRadius: BorderRadiusGeometry.circular(16),

                      ),
                      child: InkWell(
                      onTap: () => themeProvider.ChangeTheme(ThemeMode.light)
                      ,child: Text('Light Mode', style:AppStyles.white20medium ,)),
                    ),
                  ],
                ),
              );
            },);
          }, icon: Icon(Icons.arrow_drop_down_outlined))

          
        ],
      ),
    );
  }
}
