import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:news/ABI/modal/Api_constant.dart';
import 'package:news/ABI/modal/Source_response.dart';
import 'package:news/ABI/modal/Sources.dart';
import 'package:news/ABI/news/News_response.dart';
class ApiManager {

  //https://newsapi.org/v2/top-headlines/sources?apiKey=33fd65087f5c4bd492bcf16d4b42ff2c
  static Future<SourceResponse> getSource(String id)async{
    try{
      Uri url = Uri.https(ApiConstant.baseUrl,ApiConstant.endpoint1, {
        'apiKey' : ApiConstant.apiKey,
        'category' : id
      });
      var response = await http.get(url);
      var json = jsonDecode(response.body);

      return SourceResponse.fromJson(json);
    }catch(e){
      rethrow;
    }

  }

  //https://newsapi.org/v2/everything?q=bitcoin&apiKey=33fd65087f5c4bd492bcf16d4b42ff2c
  static Future<NewsResponse> getNewsBySourceId(String SourceId)async{
    try{
      Uri url = Uri.https(ApiConstant.baseUrl,ApiConstant.endpoint2, {
        'apiKey' : ApiConstant.apiKey,
        'sources' : SourceId
      });
      var response = await http.get(url);
      var json = jsonDecode(response.body);

      return NewsResponse.fromJson(json);
    }catch(e){
      rethrow;
    }

  }
  static Future<NewsResponse> getNewsBySearch(String Search)async{
    try{
      Uri url = Uri.https(ApiConstant.baseUrl,ApiConstant.endpoint2, {
        'apiKey' : ApiConstant.apiKey,
        'q' : Search
      });
      var response = await http.get(url);
      var json = jsonDecode(response.body);

      return NewsResponse.fromJson(json);
    }catch(e){
      rethrow;
    }

  }
}