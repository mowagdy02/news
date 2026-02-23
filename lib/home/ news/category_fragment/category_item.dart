import 'package:flutter/material.dart';
import 'package:news/home/%20news/category_fragment/category.dart';
import 'package:news/utils/app_colors.dart';
import 'package:news/utils/app_styles.dart';

class CategoryItem extends StatelessWidget {
  final Category category;
  final int index;
  const CategoryItem({super.key,required this.category,required this.index});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Stack(
      alignment: index%2 == 0 ? AlignmentGeometry.centerRight:AlignmentGeometry.centerLeft,
      children: [
        Container(
          clipBehavior:Clip.antiAlias ,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
          ),
          child: Image.asset(category.image),
        ),
        Container(
          margin: EdgeInsets.symmetric(horizontal: width * 0.08),
          height: height * 0.2,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly ,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(category.title,style:
              Theme.of(context).textTheme.labelLarge),
              Container(
                width: width * 0.4,
                padding: index%2 == 0 ? EdgeInsets.only(left: height * 0.01):
                 EdgeInsets.only(right: height * 0.01),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(84),
                  color: AppColors.grayColor
                ),
                child: Row(
                  textDirection: index%2 == 0 ? TextDirection.ltr:TextDirection.rtl,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("View all",style: Theme.of(context).textTheme.headlineMedium,),
                    CircleAvatar(
                      radius: 25,
                      backgroundColor: Theme.of(context).primaryColor,
                      child:index%2 == 0 ? Icon(Icons.arrow_forward_ios, color: Theme.of(context).splashColor,):
                       Icon(Icons.arrow_back_ios, color: Theme.of(context).splashColor,)
                    )
                  ],
                ),
              )
            ],
          ),
        )
      ],
    );
  }
}
