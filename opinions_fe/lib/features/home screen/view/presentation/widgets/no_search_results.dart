import "package:flutter/material.dart";
import "package:opinions/core/themes/app_colors.dart";

class NoSearchResults extends StatelessWidget {
  const NoSearchResults({super.key, });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 25),
      decoration: BoxDecoration(
        color: AppColors.blueShade1
      ),
      child: Column(
        children: [
          Icon(Icons.folder_open_outlined),
          const SizedBox(height: 30),
          Text("Oops, nothing here..."),
          const SizedBox(height: 10),
          Text("No relevant results as per your query"),
        ],
      ),
    );
  }
}
