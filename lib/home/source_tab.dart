import 'package:flutter/material.dart';
import 'package:news/models/source_response.dart';
import 'package:news/utils/app_styles.dart';

class SourceTab extends StatelessWidget {
  final Source source;
  final bool isSelected;

  SourceTab({super.key,required this.source,required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Text(source.name??"" , style: isSelected? Theme.of(context).textTheme.bodyLarge
    :  Theme.of(context).textTheme.bodyMedium
    );
  }
}
