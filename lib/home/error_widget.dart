import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news/api/api_manager.dart';
import 'package:news/utils/app_styles.dart';

class MainErrorWidget extends StatelessWidget {
  String error;
  final VoidCallback onPressed;
  MainErrorWidget({super.key,required this.error,required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 10,
      children: [
        Text(error),
        ElevatedButton(onPressed: onPressed,
            child: Text("Try Again",style: AppStyles.medium20black,))
      ],
    );
  }
}
