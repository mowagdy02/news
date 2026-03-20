import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:news/api/api_constants.dart';
import 'package:news/api/end_points.dart';
import 'package:news/models/news_response.dart';
import 'package:news/models/source_response.dart';
import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
/* https://newsapi.org/v2/top-headlines/sources?apiKey=3573b1b97b6e422690b5aa2c88b0b1fd */

class ApiManager {
  // static Future<SourceResponse> getSources(String categoryId) async {
  //   Uri url = Uri.https(ApiConstants.baseUrl, EndPoints.sourceApi, {
  //     'apiKey': ApiConstants.apiKey,
  //     'category': categoryId,
  //   });
  //   var response = await http.get(url);
  //   try {
  //     return SourceResponse.fromJson(jsonDecode(response.body));
  //   } catch (e) {
  //     rethrow;
  //   }
  // }
  //
  // static Future<NewsResponse> getNews(String sourceId) async {
  //   Uri url = Uri.https(ApiConstants.baseUrl, EndPoints.newsApi, {
  //     'apiKey': ApiConstants.apiKey,
  //     'sources': sourceId,
  //   });
  //   var response = await http.get(url);
  //   try {
  //     return NewsResponse.fromJson(jsonDecode(response.body));
  //   } catch (e) {
  //     rethrow;
  //   }
  // }

  static final dio = Dio(
    BaseOptions(
      baseUrl: 'https://newsapi.org',
      queryParameters: {
        'apiKey': ApiConstants.apiKey,
      },

    )
  )..interceptors.add(PrettyDioLogger(
      requestHeader: true,
  ));

  static Future<SourceResponse> getSourcesDio(String categoryId) async {
    try {
      var response = await dio.get(
        EndPoints.sourceApi,
        queryParameters: {
          'category': categoryId,
        },
      );

      dynamic json = response.data;
      return SourceResponse.fromJson(json);
    } catch (e) {
      rethrow;
    }
  }

  static Future<NewsResponse> getNewsDio(String sourceId) async {
    try {
      var response = await dio.get(
        EndPoints.newsApi,
        queryParameters: {
          'sources': sourceId,
        },
      );
      dynamic json = response.data;
      return NewsResponse.fromJson(json);
    } catch (e) {
      rethrow;
    }
  }

  ApiManager(){
    dio.interceptors.add(LogInterceptor(
      request: true
    ));
  }
}
