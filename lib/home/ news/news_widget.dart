import 'package:flutter/material.dart';
import 'package:news/api/api_manager.dart';
import 'package:news/home/%20news/news_item.dart';
import 'package:news/home/error_widget.dart';
import 'package:news/home/loading_widget.dart';
import 'package:news/models/news_response.dart';
import 'package:news/models/source_response.dart';
import 'package:news/utils/app_styles.dart';

class NewsWidget extends StatefulWidget {
  final Source source;
  const NewsWidget({super.key,required this.source});

  @override
  State<NewsWidget> createState() => _NewsWidgetState();
}

class _NewsWidgetState extends State<NewsWidget> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<NewsResponse>(future: ApiManager.getNews(widget.source.id??""),
        builder: (context, snapshot) {
          if(snapshot.connectionState == ConnectionState.waiting){
            return LoadingWidget();
          }
          else if(snapshot.hasError){
            return MainErrorWidget(error: "Something went wrong",
                onPressed: () {
              ApiManager.getNews(widget.source.id??"");
              setState(() {

              });
                },);
          }
          if(snapshot.data?.status == "error"){
            return MainErrorWidget(error: snapshot.data!.message!,
              onPressed: () {
                ApiManager.getNews(widget.source.id??"");
                setState(() {

                });
              },);
          }
          var newsList = snapshot.data?.articles??[];
          if(newsList.isEmpty){
            return Center(child: Text("No Sources Found",
              style: Theme.of(context).textTheme.headlineLarge,),);
          }
          return ListView.builder(itemBuilder: (context, index) {
            return NewsItem(news: newsList[index]);
          },itemCount: newsList.length,);
        },);
  }
}
