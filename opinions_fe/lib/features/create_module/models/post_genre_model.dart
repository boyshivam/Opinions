import 'package:opinions/features/create_module/enums/post_genre_enum.dart';

class PostGenreModel {
  const PostGenreModel({
    required this.genreName,
    required this.genreEnum,
    required this.genreColor,
  });

  final String genreName;
  final PostGenreEnum genreEnum;
  final String genreColor;
}
