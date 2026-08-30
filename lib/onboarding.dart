import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:learn_flutter_blog_club/auth.dart';
import 'package:learn_flutter_blog_club/data.dart';
import 'package:learn_flutter_blog_club/gen/assets.gen.dart';
import 'package:learn_flutter_blog_club/home.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  final PageController _pageController = PageController();
  final List<OnBoardingItem> items = AppDatabase.onBoardingItems;
  int page = 0;

  @override
  void initState() {
    super.initState();
    _pageController.addListener(() {
      if (_pageController.page != null) {
        final int currentPage = _pageController.page!.round();
        if (currentPage != page) {
          setState(() {
            page = currentPage;
          });
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    var themeData = Theme.of(context);
    return Scaffold(
      backgroundColor: themeData.colorScheme.surface,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 32, bottom: 8),
                child: Assets.img.background.onboarding.image(),
              ),
            ),
            Container(
              height: 300,
              padding: EdgeInsets.symmetric(vertical: 32),
              decoration: BoxDecoration(
                color: themeData.colorScheme.surfaceContainer,
                boxShadow: [
                  BoxShadow(blurRadius: 20, color: Colors.black.withAlpha(10)),
                ],
                borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
              ),
              child: Column(
                children: [
                  Expanded(
                    child: PageView.builder(
                      controller: _pageController,
                      itemCount: items.length,
                      itemBuilder: (context, index) {
                        final item = items[index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 32),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.title,
                                style: themeData.textTheme.headlineMedium,
                              ),
                              SizedBox(height: 16),
                              Text(
                                item.description,
                                style: themeData.textTheme.titleMedium!.apply(
                                  fontSizeDelta: 0.9,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  Container(
                    height: 60,
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SmoothPageIndicator(
                          controller: _pageController,
                          count: items.length,
                          effect: ExpandingDotsEffect(
                            activeDotColor: themeData.colorScheme.primary,
                            dotColor: themeData.colorScheme.primary.withAlpha(
                              10,
                            ),
                            dotWidth: 8,
                            dotHeight: 8,
                          ),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            if (page == items.length - 1) {
                              Navigator.of(context).pushReplacement(
                                MaterialPageRoute(
                                  builder: (cotext) {
                                    return AuthScreen();
                                  },
                                ),
                              );
                            } else {
                              _pageController.animateToPage(
                                page + 1,
                                duration: Duration(milliseconds: 500),
                                curve: Curves.decelerate,
                              );
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            minimumSize: const Size(84, 60),
                          ),
                          child: Icon(
                            page == items.length - 1
                                ? CupertinoIcons.check_mark
                                : CupertinoIcons.arrow_right,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
