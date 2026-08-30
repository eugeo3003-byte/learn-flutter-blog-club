import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:learn_flutter_blog_club/article.dart';
import 'package:learn_flutter_blog_club/carousel/carousel_options.dart';
import 'package:learn_flutter_blog_club/carousel/carousel_slider.dart';
import 'package:learn_flutter_blog_club/data.dart';
import 'package:learn_flutter_blog_club/gen/assets.gen.dart';
import 'package:learn_flutter_blog_club/gen/fonts.gen.dart';

class HomeScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData themeData = Theme.of(context);
    final TextTheme textTheme = themeData.textTheme;
    final stories = AppDatabase.stories;
    final posts = AppDatabase.posts;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(32, 16, 32, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Hi, Jonathan!", style: textTheme.titleMedium),
                    Assets.img.icons.notification.image(width: 32, height: 32),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(32, 0, 0, 16),
                child: Text("Explore tody's", style: textTheme.headlineMedium),
              ),
              _StoryList(stories: stories),
              SizedBox(height: 16),
              _CategoryList(),
              _PostList(posts: posts),
              SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

class _CategoryList extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final categories = AppDatabase.categories;

    return CarouselSlider.builder(
      itemCount: categories.length,
      itemBuilder: (context, index, realIndex) {
        final category = categories[index];
        return _Category(
          category: category,
          left: realIndex == 0 ? 32 : 8,
          right: realIndex == categories.length - 1 ? 32 : 8,
        );
      },

      options: CarouselOptions(
        scrollDirection: Axis.horizontal,
        viewportFraction: 0.8,
        aspectRatio: 1.2,
        initialPage: 0,
        disableCenter: true,
        enableInfiniteScroll: false,
        enlargeCenterPage: true,
        enlargeStrategy: CenterPageEnlargeStrategy.height,
        padEnds: false,
        scrollPhysics: BouncingScrollPhysics(),
      ),
    );
  }
}

class _Category extends StatelessWidget {
  final Category category;
  final double left;
  final double right;

  const new({required this.category, required this.left, required this.right});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.fromLTRB(left, 0, right, 0),
      child: Stack(
        children: [
          Positioned.fill(
            top: 100,
            left: 56,
            right: 65,
            bottom: 24,

            child: Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(blurRadius: 20, color: Color(0xaa0d253c)),
                ],
              ),
            ),
          ),
          Positioned.fill(
            child: Container(
              margin: EdgeInsets.fromLTRB(0, 0, 0, 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(32),
              ),
              foregroundDecoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.center,
                  colors: [Color(0xff0d253c), Colors.transparent],
                ),
                borderRadius: BorderRadius.circular(32),
              ),
              child: ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(32),
                child: Image.asset(
                  "assets/img/posts/large/${category.imageFileName}",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 48,
            left: 32,
            child: Text(
              category.title,
              style: Theme.of(context).textTheme.titleLarge!
                  .apply(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}

class _StoryList extends StatelessWidget {
  const new({required this.stories});

  final List<StoryData> stories;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.sizeOf(context).width,
      height: 100,
      child: ListView.builder(
        itemCount: stories.length,
        scrollDirection: Axis.horizontal,
        physics: BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 32),
        itemBuilder: (context, index) {
          final story = stories[index];
          return _Story(story: story);
        },
      ),
    );
  }
}

class _Story extends StatelessWidget {
  const new({required this.story});

  final StoryData story;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4, vertical: 2),

      child: Column(
        children: [
          Stack(
            children: [
              story.isViewed ? _profileImageViewed() : _profileImageNormal(),

              Positioned(
                bottom: 0,
                right: -0,
                child: Image.asset(
                  "assets/img/icons/${story.iconFileName}",
                  width: 24,
                  height: 24,
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          Text(story.name),
        ],
      ),
    );
  }

  Widget _profileImageNormal() {
    return Container(
      width: 68,
      height: 68,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          colors: [Color(0xff376aed), Color(0xff49b0e2), Color(0xff376afb)],
        ),
      ),
      child: Container(
        margin: EdgeInsets.all(2),
        padding: EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
        ),
        child: _profileImage(),
      ),
    );
  }

  Widget _profileImageViewed() {
    return SizedBox(
      width: 68,
      height: 68,
      child: DottedBorder(
        options: RoundedRectDottedBorderOptions(
          dashPattern: [8, 3],
          strokeWidth: 2,
          padding: EdgeInsets.all(5),
          color: Color(0xff7b8bb2),
          radius: Radius.circular(24),
        ),

        child: Container(
          width: 68,
          height: 68,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(24)),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
            ),
            child: _profileImage(),
          ),
        ),
      ),
    );
  }

  Widget _profileImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(17),
      child: Image.asset("assets/img/stories/${story.imageFileName}"),
    );
  }
}

class _PostList extends StatelessWidget {
  const new({required this.posts});

  final List<PostData> posts;

  @override
  Widget build(BuildContext context) {
    final posts = AppDatabase.posts;
    final themeData = Theme.of(context);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(32, 0, 24, 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text("Latest News", style: themeData.textTheme.headlineSmall),
              TextButton(
                onPressed: () {},
                child: Text("More", style: TextStyle(color: Color(0xff376aed))),
              ),
            ],
          ),
        ),
        ListView.builder(
          scrollDirection: Axis.vertical,
          itemExtent: 141,
          shrinkWrap: true,
          itemCount: posts.length,
          physics: ClampingScrollPhysics(),
          itemBuilder: (context, index) {
            return PostItem(post: posts[index]);
          },
        ),
      ],
    );
  }
}

class PostItem extends StatelessWidget {
  const PostItem({required this.post});

  final PostData post;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.of(context)
            .push(MaterialPageRoute(builder: (context) => ArticleScreen()));
      },
      child: Container(
        height: 149,
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(blurRadius: 10, color: Color(0x1a5282ff))],
          borderRadius: BorderRadius.circular(16),
        ),
        margin: EdgeInsets.fromLTRB(32, 8, 32, 8),
        child: _post(context),
      ),
    );
  }

  Widget _post(BuildContext context) {
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadiusGeometry.circular(16),
          child: Image.asset("assets/img/posts/small/${post.imageFileName}"),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  post.caption,
                  style: TextStyle(
                    fontFamily: FontFamily.avenir,
                    color: Color(0xff376aed),
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
                Text(post.title, style: Theme.of(context).textTheme.titleSmall),
                SizedBox(height: 16),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Icon(
                      CupertinoIcons.hand_thumbsup,
                      size: 16,
                      color: Theme.of(context).textTheme.bodyMedium!.color,
                    ),
                    SizedBox(width: 4),
                    Text(
                      post.likes,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    SizedBox(width: 16),
                    Icon(
                      CupertinoIcons.clock,
                      size: 16,
                      color: Theme.of(context).textTheme.bodyMedium!.color,
                    ),
                    SizedBox(width: 4),
                    Text(
                      post.time,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),

                    Expanded(
                      child: Container(
                        alignment: Alignment.centerRight,
                        child: Icon(
                          post.isBookmarked
                              ? CupertinoIcons.bookmark_fill
                              : CupertinoIcons.bookmark,
                          size: 16,
                          color: Theme.of(context).textTheme.bodyMedium!.color,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
