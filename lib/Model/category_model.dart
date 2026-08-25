import 'package:news/utils/App_assets.dart';

class CategoryModel {


  String image;
  String title;
  String id;


  CategoryModel({required this.title, required this.id, required this.image});


  static List<CategoryModel> getCategories(bool isDark){

    return [
      CategoryModel(title: 'General', id: 'general', image: !isDark?AppAssets.general:AppAssets.generaldk),
      CategoryModel(title: 'Business', id: 'business', image:!isDark? AppAssets.buisness:AppAssets.buisnessdk),
      CategoryModel(title: 'Sports', id: 'sports', image: !isDark?AppAssets.sport:AppAssets.sportdk),
      CategoryModel(title: 'Technology', id: 'technology', image: !isDark?AppAssets.tech:AppAssets.techdk),
      CategoryModel(title: 'Entertainment', id: 'entertainment', image: !isDark?AppAssets.entertain:AppAssets.entertaindk),
      CategoryModel(title: 'Health', id: 'health', image: !isDark?AppAssets.health:AppAssets.healthdk),
      CategoryModel(title: 'Science', id: 'science', image: !isDark?AppAssets.science:AppAssets.sciencedk),
    ];
  }
}