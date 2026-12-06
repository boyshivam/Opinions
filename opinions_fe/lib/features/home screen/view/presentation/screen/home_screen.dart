import "package:opinions/features/home%20screen/view/presentation/widgets/homedash_top_section.dart";
import "package:opinions/features/home%20screen/view/presentation/widgets/no_search_results.dart";
import "package:opinions/features/home%20screen/view/presentation/widgets/posts_viewer.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:opinions/features/home%20screen/view_model/provider/all_posts_provider.dart";
import "package:flutter/material.dart";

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

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.microtask(() {
      ref.invalidate(allPostsProvider);
    });
    titleController = TextEditingController();
    contextController = TextEditingController();
    genreController = TextEditingController();

    searchBarController = TextEditingController();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    titleController.dispose();
    contextController.dispose();
    genreController.dispose();

    searchBarController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final allPosts = ref.watch(allPostsProvider);

    final allPostsNotifier = ref.read(allPostsProvider.notifier);

    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBody: true,
      body: allPosts.when(
        loading: () => Center(child: CircularProgressIndicator()),

        error: (error, stackTrace) =>
            Center(
              child: Text(
                  error.toString(), style: TextStyle(color: Colors.white)),
            ),

        data: (posts) {
          return RefreshIndicator(
            onRefresh: () async {
              await allPostsNotifier.refreshPosts();
            },
            child: Container(
              constraints: BoxConstraints.expand(),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFFf5f6f7),
                    Color(0xFFe8d8f2),
                    Color(0xFFf5f6f7),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: LayoutBuilder(
                builder: (context, constraints) {

                  final maxHeight = constraints.maxHeight;
                  final maxWidth = constraints.maxWidth;

                  return SingleChildScrollView(
                    child: Column(
                      children: [
                        // header section
                        HomedashTopSection(
                          searchBarController: searchBarController,
                        ),
                        // posts
                        if (posts.isEmpty)
                          SizedBox(
                              height:maxHeight,
                              child: Center(child: NoSearchResults())),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 25),
                          child: PostsViewer(
                            posts: posts,
                            parentHeight: constraints.maxHeight,
                            titleController: titleController,
                            contextController: contextController,
                            genreController: genreController,
                          ),
                        ),
                      ],
                    ),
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
