import 'package:flutter/material.dart';
import 'package:news/api/api_manager.dart';
import 'package:news/home/%20news/category_fragment/category.dart';
import 'package:news/home/error_widget.dart';
import 'package:news/home/loading_widget.dart';
import 'package:news/home/source_widget.dart';
import 'package:news/models/source_response.dart';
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
    return FutureBuilder<SourceResponse>(
        future: ApiManager.getSources(widget.category.id),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return LoadingWidget();
          }

          if (snapshot.hasError) {
            return MainErrorWidget(error: "Something Went Wrong",
                onPressed: () {
                  ApiManager.getSources(widget.category.id);
                },);
          }


          if (snapshot.data?.status != 'ok') {
            return Center(
              child: Text(snapshot.data!.message!),
            );
          }

          var sourceList = snapshot.data!.sources ?? [];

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
