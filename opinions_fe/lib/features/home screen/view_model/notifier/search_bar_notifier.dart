// import "package:flutter_riverpod/flutter_riverpod.dart";
// import 'package:opinions/core/common/enums/api_response_enums.dart';
// import 'package:opinions/features/create_module/enums/post_creation_enums.dart';
// import 'package:opinions/features/create_module/view_model/providers/post_repository_manager_provider.dart';
// import 'package:opinions/features/home%20screen/enums/searchbar_state_enums.dart';
// import 'package:opinions/features/home%20screen/models/fetched_post_model.dart';
// import 'package:opinions/features/home%20screen/view_model/provider/all_posts_repository_provider.dart';
//
//
// class SearchBarNotifier extends Notifier<SearchbarStateEnums>{
//
//   @override
//   SearchbarStateEnums build() {
//       // TODO: implement build
//     return  state = SearchbarStateEnums.initial;
//     }
//
//
//   Future<List<FetchedPostModel>> searchResponse(String query) {
//
//     final allPosts = ref.read(allPostsRepositoryProvider);
//
//     final response = allPosts.searchPost(query);
//
//     if(response != null) {
//
//     }
//
//   }
//
//
// }