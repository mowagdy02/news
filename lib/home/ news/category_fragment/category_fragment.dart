import 'package:flutter/foundation.dart' hide Category;
import 'package:flutter/material.dart';
import 'package:news/home/%20news/category_fragment/category_item.dart';
import 'package:news/home/drawer/home_drawer.dart';
import 'package:news/provider/Theme_mode.dart';
import 'package:news/utils/app_colors.dart';
import 'package:provider/provider.dart';
import 'category.dart';

typedef categoryOnClick = void Function(Category category);
class CategoryFragment extends StatefulWidget {
  categoryOnClick onClick;

   CategoryFragment({super.key,required this.onClick});

  @override
  State<CategoryFragment> createState() => _CategoryFragmentState();
}

class _CategoryFragmentState extends State<CategoryFragment> {
  List<Category> categoryDetails = [];

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    var appThemeProvider = Provider.of<AppThemeProvider>(context);
    bool isLight;
    if(appThemeProvider.appTheme == ThemeMode.light)
      isLight = false;
    else{
      isLight = true;
    }
    categoryDetails = Category.getCategoryDetails(isLight);
    return  Scaffold(
      drawer: Drawer(
        child: HomeDrawer(),
      ),
      appBar: AppBar(
        backgroundColor: AppColors.transparentColor,
        centerTitle: true,
        title: Text("Home",style: Theme.of(context).textTheme.headlineSmall,),
      ),
      body: Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.04),
          child: SingleChildScrollView(
            child: Column(
              spacing: height * 0.02,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Good Morning \nHere is Some News For You",
                  style: Theme.of(context).textTheme.headlineMedium,),
                ListView.separated(itemBuilder: (context, index) =>
                    InkWell(child: CategoryItem(category: categoryDetails[index],index: index,),
                      onTap:() {
                      widget.onClick(categoryDetails[index]);
                      },
                    ),
                    separatorBuilder: (context, index) => SizedBox(height: height * 0.015,),
                    itemCount: categoryDetails.length,shrinkWrap: true,physics: NeverScrollableScrollPhysics(),)
              ],
            ),
          ),
      ),
    );
  }
}
