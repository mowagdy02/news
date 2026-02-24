import 'package:flutter/material.dart';
import 'package:news/home/drawer/drawerDrop.dart';
import 'package:news/provider/Theme_mode.dart';
import 'package:news/utils/app_colors.dart';
import 'package:news/utils/app_routes.dart';
import 'package:provider/provider.dart';

class HomeDrawer extends StatefulWidget {
   HomeDrawer({super.key});

  @override
  State<HomeDrawer> createState() => _HomeDrawerState();
}

class _HomeDrawerState extends State<HomeDrawer> {
  late String selectedTheme;
  String selectedLanguage = "English";

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    var appThemeProvider = Provider.of<AppThemeProvider>(context);
    if(appThemeProvider.appTheme == ThemeMode.dark){
      selectedTheme = "Dark";
    }
    else{
      selectedTheme = "Light";
    }
    return Drawer(
      backgroundColor: AppColors.blackColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Container(
            margin: EdgeInsets.only(bottom: height * 0.01),
            padding: EdgeInsets.symmetric(vertical: height * 0.1),
            color: AppColors.whiteColor,
            child: Center(
              child: Text(
                "News App",
                style: theme.textTheme.labelMedium!.copyWith(
                  fontSize: 24,
                ),
              ),
            ),
          ),

          InkWell(
            onTap: () {
              Navigator.pushNamed(context, AppRoutes.homeRouteName);
            },
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: width * 0.02,
                vertical: height * 0.004,
              ),
              child: Row(
                children: [
                   Icon(
                    Icons.home_outlined,
                    color: AppColors.whiteColor,
                    size: 24,
                  ),
                  SizedBox(width: width * 0.03),
                  Text(
                    "Go To Home",
                    style: theme.textTheme.titleMedium!.copyWith(
                        color: AppColors.whiteColor
                    ),
                  ),
                ],
              ),
            ),
          ),

           Divider(color: AppColors.grayColor,indent:20 ,endIndent:20 ,),

          DrawerDropdownSection(
            title: "Theme",
            icon: Icons.format_paint,
            value: selectedTheme,
            items:  ["Dark", "Light"],
            onChanged: (value) {

                selectedTheme = value!;
                if (selectedTheme == "Dark"){
                  appThemeProvider.changeTheme(ThemeMode.dark);
                }
                else{
                  appThemeProvider.changeTheme(ThemeMode.light);

                }
                setState(() {

                });
            },
          ),

          SizedBox(height: height * 0.02),

          Divider(color: AppColors.grayColor,indent:20 ,endIndent:20 ,),
          
          DrawerDropdownSection(
            title: "Language",
            icon: Icons.language,
            value: selectedLanguage,
            items:  ["English", "Arabic"],
            onChanged: (value) {
              setState(() {
                selectedLanguage = value!;
              });
            },
          ),

          SizedBox(height: height * 0.02),
        ],
      ),
    );
  }
}