import 'package:flutter/material.dart';
import 'package:news/home/%20news/news_widget.dart';
import 'package:news/home/source_tab.dart';
import 'package:news/utils/app_colors.dart';

import '../api/retrofit/model/sources/source.dart';

class SourceWidget extends StatefulWidget {
  List<Source> sourceList;

  SourceWidget({super.key,
    required this.sourceList
  });

  @override
  State<SourceWidget> createState() => _SourceWidgetState();
}

class _SourceWidgetState extends State<SourceWidget> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(length: widget.sourceList.length,
        child: Column(
          children: [
            TabBar(tabs: widget.sourceList.map((source) {
              return SourceTab(source: source,
                  isSelected: selectedIndex == widget.sourceList.indexOf(source) ? true : false,

              );
            },).toList(),isScrollable: true,dividerColor: AppColors.transparentColor,
            indicatorColor: Theme.of(context).splashColor,
              tabAlignment: TabAlignment.start,
              onTap: (index) {
                selectedIndex = index;
                setState(() {

                });
              },
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height,
              child: NewsWidget(
                source: widget.sourceList[selectedIndex],
              ),
            )
          ],
        )

    );
}}
