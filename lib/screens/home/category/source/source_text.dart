import 'package:flutter/material.dart';

class SourceText extends StatelessWidget {
  final String name;
  final bool isSelected;
   SourceText({super.key, required this.name, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Text(name, style: isSelected? Theme.of(context).textTheme.bodyLarge
      :Theme.of(context).textTheme.bodyMedium ,);
  }
}
