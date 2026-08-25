import 'package:flutter/material.dart';
import 'package:news/screens/home/drawer/Custom_drop_menu.dart';
import 'package:news/screens/home/drawer/Custom_row.dart';
import 'package:news/utils/App_colors.dart';
import 'package:news/utils/App_strings.dart';
import 'package:news/utils/App_styles.dart';
import 'package:provider/provider.dart';

import '../../../provider/Theme_provider.dart';

class HomeDrawer extends StatelessWidget {
  final VoidCallback function;
   HomeDrawer({super.key, required this.function});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    var themeProvider = Provider.of<ThemeProvider>(context);

    return Drawer(
      backgroundColor: AppColors.BlackColor,
        child: Column(
          children: [
            Container(
              height: height*0.2,
              color: AppColors.WhiteColor,
              child: Center(
                child: Text('News App', style: AppStyles.black24bold,),
              ),
            ),
            Padding(
              padding:  EdgeInsets.symmetric(horizontal: width*0.04, vertical: height*0.03),
              child: Column(
                spacing: height*0.02,
                children: [
                  InkWell(
                      onTap: (){
                        function();

                      },
                      child: CustomRow(text: AppStrings.drawer1,icon: Icons.home_outlined,)),
                  Divider(color: AppColors.WhiteColor),
                  CustomRow(text: AppStrings.Theme,icon: Icons.palette_outlined,),
                  CustomDropMenu(title: themeProvider.AppTheme.isLight? 'Light' :'Dark'),
                  // Divider(color: AppColors.WhiteColor),
                  // CustomRow(text: AppStrings.Language,icon: Icons.language,),
                  // CustomDropMenu(title: 'English'),
                ],
              ),
            )

          ],
        ),
    );
  }
}
