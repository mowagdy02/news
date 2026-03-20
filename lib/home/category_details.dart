import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:news/api/api_constants.dart';
import 'package:news/api/api_manager.dart';
import 'package:news/api/retrofit/retrofit_services.dart';
import 'package:news/home/%20news/category_fragment/category.dart';
import 'package:news/home/error_widget.dart';
import 'package:news/home/loading_widget.dart';
import 'package:news/home/source_widget.dart';
import 'package:news/utils/app_colors.dart';

import 'drawer/home_drawer.dart';

class CategoryDetails extends StatefulWidget {
  final Category category;

  CategoryDetails({super.key,required this.category});

  @override
  State<CategoryDetails> createState() => _CategoryDetailsState();
}

class _CategoryDetailsState extends State<CategoryDetails> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: RetrofitServices(Dio()).getSources(ApiConstants.apiKey, widget.category.id),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return LoadingWidget();
          }

          if (snapshot.hasError) {
            return MainErrorWidget(error: "Something Went Wrong",
                onPressed: () {
                  RetrofitServices(Dio()).getSources(ApiConstants.apiKey, widget.category.id);
                },);
          }


          // if (snapshot.data?.status != 'ok') {
          //   return Center(
          //     child: Text(snapshot.data!.message!),
          //   );
          // }

          if (!snapshot.hasData || snapshot.data == null) {
            return const Center(
              child: Text("No Data Available"),
            );
          }

          var sourceList = snapshot.data?.sources ?? [];

          return Scaffold(
            drawer: Drawer(
              child: HomeDrawer(),
            ),
            appBar: AppBar(
              backgroundColor: AppColors.transparentColor,
              title: Text("General",style: Theme.of(context).textTheme.titleMedium,),
              centerTitle: true,
            ),
            body: ListView.builder(
              itemCount: 1,
              scrollDirection:Axis.vertical ,
              itemBuilder: (context, index) {

                return SourceWidget(sourceList: sourceList);
              },
            ),
          );
        }

    );
  }
}
