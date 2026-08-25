import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'loading_widget.dart';

class CustomNewsImage extends StatelessWidget {
  String? image;
   CustomNewsImage({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadiusGeometry.circular(16),
      clipBehavior: Clip.antiAlias,
      child:CachedNetworkImage(
        imageUrl: image??'',
        placeholder: (context, url) => LoadingWidget(),
        errorWidget: (context, url, error) => Icon(Icons.error),
      ),
    );
  }
}
