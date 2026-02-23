import 'package:flutter/material.dart';
import 'package:news/utils/app_colors.dart';

class DrawerDropdownSection extends StatelessWidget {
  final String title;
  final IconData icon;
  final String value;
  final List<String> items;
  final ValueChanged<String?> onChanged;

   DrawerDropdownSection({
    super.key,
    required this.title,
    required this.icon,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final width = MediaQuery.of(context).size.width;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        /// Title Row
        Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.03),
          child: Row(
            children: [
              Icon(icon, color: AppColors.whiteColor),
              SizedBox(width: width * 0.02),
              Text(
                title,
                style: theme.textTheme.titleMedium!.copyWith(
                  color: AppColors.whiteColor
                ),
              ),
            ],
          ),
        ),

         SizedBox(height: 12),

        /// Dropdown
        Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.03),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: width * 0.03),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.whiteColor),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: value,
                dropdownColor: AppColors.blackColor,
                icon:  Icon(
                  Icons.keyboard_arrow_down,
                  color: AppColors.whiteColor,
                ),
                style: theme.textTheme.bodyLarge!.copyWith(
                    color: AppColors.whiteColor
                ),
                isExpanded: true,
                items: items
                    .map(
                      (e) => DropdownMenuItem(
                    value: e,
                    child: Text(e),
                  ),
                )
                    .toList(),
                onChanged: onChanged,
              ),
            ),
          ),
        ),
      ],
    );
  }
}