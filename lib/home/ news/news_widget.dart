import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:news/api/api_constants.dart';
import 'package:news/api/api_manager.dart';
import 'package:news/api/retrofit/retrofit_services.dart';
import 'package:news/home/%20news/article_screen.dart';
import 'package:news/home/%20news/news_item.dart';
import 'package:news/home/error_widget.dart';
import 'package:news/home/loading_widget.dart';
import 'package:news/utils/app_colors.dart';
import 'package:news/utils/app_styles.dart';
import 'package:provider/provider.dart';

import '../../api/retrofit/model/news/news.dart' show News;
import '../../api/retrofit/model/sources/source.dart';
import '../../provider/Theme_mode.dart';

class NewsWidget extends StatefulWidget {
  final Source source;

  NewsWidget({super.key, required this.source});

  @override
  State<NewsWidget> createState() => _NewsWidgetState();
}

class _NewsWidgetState extends State<NewsWidget> {
  @override
  Widget build(BuildContext context) {
    var appThemeProvider = Provider.of<AppThemeProvider>(context);
    return FutureBuilder(
      future:RetrofitServices(Dio()).getNews(ApiConstants.apiKey, widget.source.id??""),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return LoadingWidget();
        } else if (snapshot.hasError) {
          return MainErrorWidget(
            error: "Something went wrong",
            onPressed: () {
              RetrofitServices(Dio()).getNews(ApiConstants.apiKey, widget.source.id??"");
              setState(() {});
            },
          );
        }
        // if (snapshot.data?.status == "error") {
        //   return MainErrorWidget(
        //     error: snapshot.data!.message!,
        //     onPressed: () {
        //       ApiManager.getNewsDio(widget.source.id ?? "");
        //       setState(() {});
        //     },
        //   );
        // }
        var newsList = snapshot.data?.articles ?? [];
        if (newsList.isEmpty) {
          return Center(
            child: Text(
              "No Sources Found",
              style: Theme.of(context).textTheme.headlineLarge,
            ),
          );
        }
        return ListView.builder(
          itemBuilder: (context, index) {
            return InkWell(
              onTap: () {
                showNewsBottomSheet(context, newsList[index]);
              },
              child: NewsItem(news: newsList[index]),
            );
          },
          itemCount: newsList.length,
        );
      },
    );
  }

  void showNewsBottomSheet(BuildContext context, News news) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.transparentColor,
      isScrollControlled: true,
      builder: (context) {
        final theme = Theme.of(context);
        final height = MediaQuery.of(context).size.height;
        var appThemeProvider = Provider.of<AppThemeProvider>(context);

        return Container(
          height: height * 0.5,
          decoration: BoxDecoration(
            color: appThemeProvider.appTheme == ThemeMode.dark? AppColors.whiteColor: AppColors.blackColor,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: EdgeInsets.all(5),
                child: ClipRRect(
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                  child: Image.network(
                    news.urlToImage ?? "",
                    height: height * 0.3,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          child: Text(
                            news.content ?? "",
                            style: theme.textTheme.labelLarge!.copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 12),

                      /// Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: appThemeProvider.appTheme == ThemeMode.dark?
                            AppColors.blackColor:AppColors.whiteColor,
                            padding: EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () {
                            Navigator.pop(context);

                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    ArticleWebViewScreen(url: news.url ?? ""),
                              ),
                            );
                          },
                          child: Text(
                            "View Full Article",
                            style: theme.textTheme.headlineMedium,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
