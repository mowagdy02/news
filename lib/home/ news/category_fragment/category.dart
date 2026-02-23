import 'package:news/utils/app_assets.dart';

class Category {
  String id;
  String title;
  String image;

  Category({
    required this.id,
    required this.title,
    required this.image,
  });

  static List<Category> getCategoryDetails(bool isDark) {
    return [
      Category(
        id: "general",
        title: "General",
        image: isDark
            ? AppAssets.general       // 🔁 reversed
            : AppAssets.generalDark,
      ),
      Category(
        id: "business",
        title: "Business",
        image: isDark
            ? AppAssets.busniess
            : AppAssets.busniessDark,
      ),
      Category(
        id: "entertainment",
        title: "Entertainment",
        image: isDark
            ? AppAssets.entertainment
            : AppAssets.entertainmentDark,
      ),
      Category(
        id: "health",
        title: "Health",
        image: isDark
            ? AppAssets.helth
            : AppAssets.helthDark,
      ),
      Category(
        id: "science",
        title: "Science",
        image: isDark
            ? AppAssets.science
            : AppAssets.scienceDark,
      ),

      Category(
        id: "technology",
        title: "Technology",
        image: isDark
            ? AppAssets.technology
            : AppAssets.technologyDark,
      ),
      Category(
        id: "sports",
        title: "Sports",
        image: isDark
            ? AppAssets.sport
            : AppAssets.sportDark,
      ),
    ];
  }
}