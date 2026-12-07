import "package:opinions/core/themes/app_colors.dart";
import "package:opinions/features/home%20screen/view/presentation/widgets/homedash_top_section.dart";
import "package:opinions/features/home%20screen/view/presentation/widgets/no_search_results.dart";
import "package:opinions/features/home%20screen/view/presentation/widgets/posts_viewer.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:opinions/features/home%20screen/view_model/provider/all_posts_provider.dart";
import "package:flutter/material.dart";
import "package:opinions/features/home%20screen/view_model/provider/navigation_visibility_provider.dart";

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  late TextEditingController titleController;
  late TextEditingController genreController;
  late TextEditingController contextController;

  // search bar text controller
  late TextEditingController searchBarController;

  // scroll controller
  late ScrollController screenScrollController;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.invalidate(allPostsProvider);
    });

    titleController = TextEditingController();
    contextController = TextEditingController();
    genreController = TextEditingController();

    // text editing controller for search bar
    searchBarController = TextEditingController();

    // scroll controller for home screen
    screenScrollController = ScrollController();

    // handle the scroll
    screenScrollController.addListener(() {
      final scrollNotifier = ref.read(navigationVisibilityProvider.notifier);
      scrollNotifier.handleScroll(screenScrollController);
    });
  }

  @override
  void dispose() {
    titleController.dispose();
    contextController.dispose();
    genreController.dispose();

    searchBarController.dispose();

    screenScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final allPosts = ref.watch(allPostsProvider);

    final allPostsNotifier = ref.read(allPostsProvider.notifier);

    return Scaffold(
      backgroundColor: AppColors.scaffoldBgColor1,
      extendBody: true,
      body: allPosts.when(
        loading: () => Center(child: CircularProgressIndicator()),

        error: (error, stackTrace) => Center(
          child: Text(error.toString(), style: TextStyle(color: Colors.white)),
        ),

        data: (posts) {
          return RefreshIndicator(
            onRefresh: () async {
              await allPostsNotifier.refreshPosts();
            },
            child: Container(
              constraints: BoxConstraints.expand(),

              child: LayoutBuilder(
                builder: (context, constraints) {
                  final maxHeight = constraints.maxHeight;

                  final scrollUi = ref.watch(navigationVisibilityProvider);

                  return Column(
                    children: [
                      // header section
                      AnimatedSize(
                        duration: const Duration(milliseconds: 250),
                        alignment: Alignment.topCenter,
                        child: SizedBox(
                          height: scrollUi ? null : 0,
                          child: HomedashTopSection(
                            searchBarController: searchBarController,
                          ),
                        ),
                      ),

                      if (posts.isEmpty)
                        SizedBox(
                          height: maxHeight,
                          child: Center(child: NoSearchResults()),
                        ),

                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(0, 0, 0, 10),
                          child: PostsViewer(
                            screenScrollController: screenScrollController,
                            posts: posts,
                            parentHeight: constraints.maxHeight,
                            titleController: titleController,
                            contextController: contextController,
                            genreController: genreController,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
