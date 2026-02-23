import 'package:flutter/material.dart';
import 'package:news/home/%20news/category_fragment/category.dart';
import 'package:news/home/%20news/category_fragment/category_fragment.dart';
import 'package:news/home/category_details.dart';
import 'package:news/home/drawer/home_drawer.dart';
import 'package:news/utils/app_colors.dart';

class HomeScreen extends StatefulWidget {
   HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: selectedCategory == null ? CategoryFragment(onClick: onClick,):
      CategoryDetails(category: selectedCategory!,)
      ,
    );
  }

  Category? selectedCategory;

  void onClick(Category category){
    selectedCategory = category;
    setState(() {

    });
  }
}
