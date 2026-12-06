


import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:opinions/features/home%20screen/repository/all_posts_repository.dart';
import 'package:opinions/features/registration/repository/services/token_storge_service.dart';

final allPostsRepositoryProvider = Provider((ref) {

  final client = http.Client();
  final tokenStorage = TokenStorgeService();

  return AllPostsRepository(client: client, tokenStorage: tokenStorage);
});