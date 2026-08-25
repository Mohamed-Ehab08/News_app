import 'package:flutter/material.dart';

class MainErrorWidget extends StatelessWidget {
  String errorMessage;
  VoidCallback func;
   MainErrorWidget({super.key, required this.errorMessage, required this.func});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(errorMessage),
        ElevatedButton(onPressed: func,
            child: Text('Try Again'),

        )
      ],
    );
  }
}
