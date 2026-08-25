import 'package:flutter/material.dart';
import 'package:news/utils/App_colors.dart';
import 'package:news/utils/App_styles.dart';

class CustomRow extends StatelessWidget {

  IconData icon;
  String text;
   CustomRow({super.key, required this.icon,  required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 12,
      children: [
        Icon(icon, color: AppColors.WhiteColor,),
        Text(text, style: AppStyles.white24bold,)
      ],
    );
  }
}
