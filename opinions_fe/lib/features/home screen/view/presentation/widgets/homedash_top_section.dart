import "package:flutter/material.dart";
import "package:opinions/core/themes/app_colors.dart";
import "package:opinions/features/home%20screen/view/presentation/widgets/homedash_searchbar.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";


class HomedashTopSection extends ConsumerWidget {
  const HomedashTopSection({super.key, required this.searchBarController});

  final TextEditingController searchBarController;



  @override
  Widget build(BuildContext context, WidgetRef ref) {


    return Container(
      padding:  EdgeInsets.fromLTRB(25, MediaQuery.of(context).padding.top + 10, 25, 10),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors:
        [AppColors.blueShade1, AppColors.blueShade3])
      ),

      child: Column(
        children: [
          Row(
            children: [
              Align(
                alignment: Alignment.center,
                child: Text(
                  "Opinions",
                  style: TextStyle(
                    color: Colors.deepPurple,
                    decoration: TextDecoration.none,
                    fontSize: 22,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 5,),
          HomedashSearchbar(searchBarController: searchBarController)
        ],
      ),
    );
  }
}
