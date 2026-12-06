import "package:flutter/material.dart";
import "package:opinions/core/themes/app_colors.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:opinions/features/home%20screen/view/presentation/widgets/on_search_timer.dart";
import "package:opinions/features/home%20screen/view_model/provider/all_posts_provider.dart";
import "package:opinions/features/home%20screen/view_model/provider/all_posts_repository_provider.dart";


class HomedashSearchbar extends ConsumerWidget {
  const HomedashSearchbar({super.key, required this.searchBarController});


  final TextEditingController searchBarController;

  @override
  Widget build(BuildContext context, WidgetRef ref) {


    // call the APi for search post logic

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: Colors.white,
        border: Border.all(color: AppColors.blueShade4, width: 1.5),
      ),
      child: TextField(
        controller: searchBarController,
        decoration: InputDecoration(
          prefixIcon: Icon(Icons.search),
          border: InputBorder.none,
        ),
        onChanged: (value) {

          // call search API function via all posts notifier
          final allPosts = ref.read(allPostsProvider.notifier);

          // create an instance of OnSearchTimer
          final searchTimer = OnSearchTimer();


          searchTimer.onSearchChanged(value, allPosts.searchPost);

        },
      ),
    );
  }
}
