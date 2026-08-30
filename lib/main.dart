import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:learn_flutter_blog_club/article.dart';
import 'package:learn_flutter_blog_club/gen/assets.gen.dart';
import 'package:learn_flutter_blog_club/gen/fonts.gen.dart';
import 'package:learn_flutter_blog_club/home.dart';
import 'package:learn_flutter_blog_club/profile.dart';

// import 'package:learn_flutter_blog_club/splash.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final Color primayTextColor = Color(0xff0d253c);
    final Color secendaryTextColor = Color(0xff2d4379);
    final Color primaryColors = Color(0xff376aed);
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: primayTextColor,
          elevation: 0,
          titleSpacing: 32,
        ),
        colorScheme: ColorScheme.light(
          primary: primaryColors,
          onPrimary: Colors.white,
          onSurface: primayTextColor,
          surface: const Color(0xffFBFCFF),
          surfaceContainer: Colors.white,
        ),
        textTheme: TextTheme(
          headlineMedium: TextStyle(
            fontFamily: FontFamily.avenir,
            fontWeight: FontWeight.w700,
            fontSize: 24,
            color: primayTextColor,
          ),

          titleLarge: TextStyle(
            fontFamily: FontFamily.avenir,
            fontWeight: FontWeight.bold,
            color: primayTextColor,
            fontSize: 18,
          ),
          titleMedium: TextStyle(
            fontFamily: FontFamily.avenir,
            color: secendaryTextColor,
            fontWeight: FontWeight.w200,
            fontSize: 18,
          ),
          bodyMedium: TextStyle(
            fontFamily: FontFamily.avenir,
            color: secendaryTextColor,
            fontSize: 12,
          ),
          headlineSmall: TextStyle(
            fontFamily: FontFamily.avenir,
            fontWeight: FontWeight.w700,
            fontSize: 20,
            color: primayTextColor,
          ),
          titleSmall: TextStyle(
            fontFamily: FontFamily.avenir,
            fontWeight: FontWeight.w400,
            fontSize: 14,
            color: primayTextColor,
          ),
          bodySmall: TextStyle(
            fontFamily: FontFamily.avenir,
            fontWeight: FontWeight.w700,
            fontSize: 10,
            color: Color(0xff7b8bb2),
          ),
          bodyLarge: TextStyle(
            fontFamily: FontFamily.avenir,
            color: primayTextColor,
            fontSize: 14,
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: ButtonStyle(
            textStyle: WidgetStateProperty.all(
              TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                fontFamily: FontFamily.avenir,
              ),
            ),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryColors,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        snackBarTheme: SnackBarThemeData(backgroundColor: primaryColors),
      ),
      debugShowCheckedModeBanner: false,
      home: MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

const int homeIndex = 0;
const int articleIndex = 1;
const int searchIndex = 2;
const int menuIndex = 3;
const double bottomNavigationHeight = 65;

class _MainScreenState extends State<MainScreen> {
  int selectedIndexScreenIndex = homeIndex;
  final GlobalKey<NavigatorState> _homeKey = GlobalKey<NavigatorState>();
  final GlobalKey<NavigatorState> _articleKey = GlobalKey<NavigatorState>();
  final GlobalKey<NavigatorState> _searchKey = GlobalKey<NavigatorState>();
  final GlobalKey<NavigatorState> _menuKey = GlobalKey<NavigatorState>();
  final List<int> _history = [];

  late final Map<int, GlobalKey<NavigatorState>> _navigatorKeys = {
    homeIndex: _homeKey,
    articleIndex: _articleKey,
    searchIndex: _searchKey,
    menuIndex: _menuKey,
  };

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, dynamic result) async {
        if (didPop) return;

        final currentNavigator =
            _navigatorKeys[selectedIndexScreenIndex]!.currentState!;

        // اگر تب فعلی صفحه قبلی داشت، همان را pop کن
        if (currentNavigator.canPop()) {
          currentNavigator.pop();
        } else {
          // اگر روی اولین صفحه از تب بودیم، برنامه را ببند یا به تب اصلی (Home) ببرو
          if (_history.isNotEmpty) {
            setState(() {
              selectedIndexScreenIndex = _history.last;
              _history.removeLast();
            });
          } else {
            // خروج کامل از برنامه
            await SystemNavigator.pop();
          }
        }
      },
      child: Scaffold(
        body: Stack(
          children: [
            Positioned.fill(
              bottom: bottomNavigationHeight,
              child: IndexedStack(
                index: selectedIndexScreenIndex,
                children: [
                  _buildTabNavigator(
                    key: _homeKey,
                    rootPage: HomeScreen(),
                    index: homeIndex,
                  ),
                  _buildTabNavigator(
                    key: _articleKey,
                    rootPage: ArticleScreen(),
                    index: articleIndex,
                  ),
                  _buildTabNavigator(
                    key: _searchKey,
                    rootPage: SearchScreen(),
                    index: searchIndex,
                  ),
                  _buildTabNavigator(
                    key: _menuKey,
                    rootPage: ProfileScreen(),
                    index: menuIndex,
                  ),
                ],
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: _BottomNavigator(
                onTab: (int index) {
                  if (selectedIndexScreenIndex != index) {
                    setState(() {
                      _history.remove(index);
                      _history.add(selectedIndexScreenIndex);
                      selectedIndexScreenIndex = index;
                    });
                  } else {
                    _navigatorKeys[index]?.currentState?.popUntil(
                      (route) => route.isFirst,
                    );
                  }
                },
                selectedIndex: selectedIndexScreenIndex,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabNavigator({
    required GlobalKey<NavigatorState> key,
    required Widget rootPage,
    required int index,
  }) {
    return key.currentState == null && selectedIndexScreenIndex != index
        ? SizedBox.shrink()
        : Navigator(
            key: key,
            onGenerateRoute: (settings) =>
                MaterialPageRoute(builder: (context) => rootPage),
          );
  }
}

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "Search Screen",
        style: Theme.of(context).textTheme.headlineMedium,
      ),
    );
  }
}

class _BottomNavigator extends StatelessWidget {
  final Function(int index) onTab;
  final int selectedIndex;

  const new({super.key, required this.onTab, required this.selectedIndex});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: SizedBox(
        height: 85,
        child: Stack(
          children: [
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                height: 65,
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 20,
                      color: Color(0x9b8487).withValues(alpha: 0.3),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _BottomNavigationItem(
                      iconFileName: "Home.png",
                      activeIconFileName: "Home.png",
                      title: "Home",
                      onTab: () {
                        onTab(homeIndex);
                      },
                      isActive: selectedIndex == homeIndex,
                    ),
                    _BottomNavigationItem(
                      iconFileName: "Articles.png",
                      activeIconFileName: "Article.png",
                      title: "Articles",
                      onTab: () {
                        onTab(articleIndex);
                      },
                      isActive: selectedIndex == articleIndex,
                    ),
                    Expanded(child: Container()),
                    _BottomNavigationItem(
                      iconFileName: "Search.png",
                      activeIconFileName: "Search.png",
                      title: "Search",
                      onTab: () {
                        onTab(searchIndex);
                      },
                      isActive: selectedIndex == searchIndex,
                    ),
                    _BottomNavigationItem(
                      iconFileName: "Menu.png",
                      activeIconFileName: "Menu.png",
                      title: "Menu",
                      onTab: () {
                        onTab(menuIndex);
                      },
                      isActive: selectedIndex == menuIndex,
                    ),
                  ],
                ),
              ),
            ),
            _plusButton(),
          ],
        ),
      ),
    );
  }

  Widget _plusButton() {
    return Center(
      child: Container(
        width: 65,
        height: 85,
        alignment: Alignment.topCenter,
        child: Container(
          height: bottomNavigationHeight,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(32.5),
            color: Color(0xff376aed),
            border: Border.all(color: Colors.white, width: 4),
          ),
          child: Assets.img.icons.plus.image(),
        ),
      ),
    );
  }
}

class _BottomNavigationItem extends StatelessWidget {
  final String iconFileName;
  final String activeIconFileName;
  final String title;
  final Function() onTab;
  final bool isActive;

  const new({
    super.key,
    required this.iconFileName,
    required this.activeIconFileName,
    required this.title,
    required this.onTab,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    var themeData = Theme.of(context);
    return Expanded(
      child: InkWell(
        onTap: onTab,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Image.asset("assets/img/icons/$iconFileName"),
            SizedBox(height: 4),
            Text(
              title,
              style: themeData.textTheme.bodySmall!.apply(
                color: isActive
                    ? themeData.colorScheme.primary
                    : themeData.textTheme.bodySmall!.color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
