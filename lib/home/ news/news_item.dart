import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../api/retrofit/model/news/news.dart';
import 'package:news/home/loading_widget.dart';

import 'package:news/utils/app_styles.dart';

class NewsItem extends StatelessWidget {
  final News news;
  const NewsItem({super.key,required this.news});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Container(
      margin: EdgeInsets.symmetric(horizontal: width * 0.02,vertical: height*0.01),
      padding: EdgeInsets.symmetric(horizontal: width * 0.02 , vertical:  height* 0.01),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: BoxBorder.all(color: Theme.of(context).splashColor,width: 2),
      ),
      child: Column(
        spacing: 10,
        children: [
         ClipRRect(
           borderRadius: BorderRadiusGeometry.circular(8),
           child:  CachedNetworkImage(
             imageUrl: news.urlToImage??"",
             placeholder: (context, url) => LoadingWidget(),
             errorWidget: (context, url, error) => Icon(Icons.error),
           ),
         ),
          Text(news.title??"",style: Theme.of(context).textTheme.bodyLarge
          ),
          Row(
            children: [

              Expanded(
                child: Text("By:${news.author}",style:AppStyles.medium12gray
                 ),
              ),
              Text("${news.publishedAt}",style: AppStyles.medium12gray
              ),
            ],
          )
        ],
      ),
    );
  }
}
