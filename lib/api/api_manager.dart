import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:news/api/api_constants.dart';
import 'package:news/api/end_points.dart';
import 'package:news/models/news_response.dart';
import 'package:news/models/source_response.dart';

/* https://newsapi.org/v2/top-headlines/sources?apiKey=3573b1b97b6e422690b5aa2c88b0b1fd */

class ApiManager {
static Future<SourceResponse> getSources(String categoryId)async{
    Uri url = Uri.https(ApiConstants.baseUrl,EndPoints.sourceApi,{
      'apiKey' :ApiConstants.apiKey,
      'category':categoryId
    });
    var response = await http.get(url);
    try{
    return SourceResponse.fromJson(jsonDecode(response.body));}
    catch(e){
      rethrow;
    }
  }
  
  static Future<NewsResponse> getNews(String sourceId) async {
  Uri url =Uri.https(ApiConstants.baseUrl,EndPoints.newsApi,{
    'apiKey' :ApiConstants.apiKey,
    'sources' :sourceId
  });
  var response = await http.get(url);
  try{
    return NewsResponse.fromJson(jsonDecode(response.body));}
  catch(e){
    rethrow;
  }
}
}