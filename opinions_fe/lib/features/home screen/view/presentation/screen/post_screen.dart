import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:opinions/core/utils/helpers/local_time_zone_helper.dart';
import 'package:opinions/features/home%20screen/models/fetched_post_model.dart';

class PostScreen extends StatelessWidget {
  const PostScreen({super.key, required this.post});

  final FetchedPostModel post;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final timeZone = LocalTimeZoneHelper.convertToLocalTZ(
            post.responseModel.dateTime,
          );

          return Container(
            padding: EdgeInsets.fromLTRB(
              25,
              MediaQuery.of(context).padding.top + 10,
              25,
              10,
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        context.pop();
                      },
                      child: Icon(Icons.arrow_back, size: 30),
                    ),

                    Text(post.responseModel.title),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Text(post.responseModel.genre),
                    Spacer(),
                    Text(timeZone),
                  ],
                ),
                const SizedBox(height: 40),
                Text(post.responseModel.context),
              ],
            ),
          );
        },
      ),
    );
  }
}
