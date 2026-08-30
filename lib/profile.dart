import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:learn_flutter_blog_club/data.dart';
import 'package:learn_flutter_blog_club/gen/assets.gen.dart';
import 'package:learn_flutter_blog_club/home.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});
  final List<PostData> posts = AppDatabase.posts;

  @override
  Widget build(BuildContext context) {
    var themeData = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          physics: BouncingScrollPhysics(),
          slivers: [
            SliverAppBar(
              elevation: 0,
              backgroundColor: themeData.colorScheme.surface.withValues(
                alpha: 0,
              ),
              title: Text("Profile"),
              actions: [
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.more_horiz_rounded),
                ),
                SizedBox(width: 16),
              ],
            ),
            SliverList(
              delegate: SliverChildListDelegate.fixed([
                Stack(
                  children: [
                    Container(
                      margin: EdgeInsets.fromLTRB(32, 0, 32, 64),
                      decoration: BoxDecoration(
                        color: themeData.colorScheme.surfaceContainer,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 20,
                            color: themeData.colorScheme.onSurface.withValues(
                              alpha: 0.1,
                            ),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
                            child: Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: Assets.img.stories.story8.image(
                                    width: 84,
                                    height: 84,
                                  ),
                                ),
                                SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text('@joviedan'),
                                      SizedBox(height: 4),
                                      Text(
                                        'Jovi Daniel',
                                        style: themeData.textTheme.bodyLarge!
                                            .copyWith(
                                              fontWeight: FontWeight.w700,
                                              fontSize: 15,
                                            ),
                                      ),
                                      SizedBox(height: 8),
                                      Text(
                                        'UX Designer',
                                        style: themeData.textTheme.bodyLarge!
                                            .apply(
                                              color:
                                                  themeData.colorScheme.primary,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(32, 0, 32, 0),
                            child: Text(
                              'About me',
                              style: themeData.textTheme.titleLarge,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(32, 4, 32, 32),
                            child: Text(
                              'Madison Blackstone is a director of user experience design, with experience managing global teams.',
                              style: themeData.textTheme.bodyLarge!.copyWith(
                                fontWeight: FontWeight.w200,
                              ),
                            ),
                          ),
                          SizedBox(height: 24),
                        ],
                      ),
                    ),
                    Positioned(
                      bottom: 32,
                      left: 96,
                      right: 96,
                      height: 32,
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              blurRadius: 30,
                              color: themeData.colorScheme.onSurface.withValues(
                                alpha: 0.8,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 32,
                      left: 64,
                      right: 64,
                      child: Container(
                        height: 68,
                        decoration: BoxDecoration(
                          color: themeData.colorScheme.primary,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 1,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Color(0xff2151CD),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      "52",
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: themeData.colorScheme.onPrimary,
                                      ),
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      "Post",
                                      style: themeData.textTheme.bodyLarge!
                                          .copyWith(
                                            color:
                                                themeData.colorScheme.onPrimary,
                                            fontWeight: FontWeight.w200,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "250",
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: themeData.colorScheme.onPrimary,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    "Following",
                                    style: themeData.textTheme.bodyLarge!
                                        .copyWith(
                                          color:
                                              themeData.colorScheme.onPrimary,
                                          fontWeight: FontWeight.w200,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "4.5k",
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: themeData.colorScheme.onPrimary,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    "Followers",
                                    style: themeData.textTheme.bodyLarge!
                                        .copyWith(
                                          color:
                                              themeData.colorScheme.onPrimary,
                                          fontWeight: FontWeight.w200,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                Container(
                  decoration: BoxDecoration(
                    color: themeData.colorScheme.surfaceContainer,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(32),
                      topRight: Radius.circular(32),
                    ),
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(32, 16, 32, 16),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Text(
                                "My Post",
                                style: themeData.textTheme.titleLarge,
                              ),
                            ),
                            IconButton(
                              icon: Assets.img.icons.grid.svg(),
                              onPressed: () {},
                            ),
                            IconButton(
                              icon: Assets.img.icons.table.svg(),
                              onPressed: () {},
                            ),
                          ],
                        ),
                      ),
                      for (int i = 0; i < posts.length; i++)
                        PostItem(post: posts[i]),
                    ],
                  ),
                ),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}
