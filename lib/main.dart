import 'package:animated_notch_bottom_bar/animated_notch_bottom_bar/animated_notch_bottom_bar.dart';
import 'package:flutter/material.dart';
import 'package:wallpaper/pages/DiscoverPage.dart';
import 'package:wallpaper/pages/HomePage.dart';
import 'package:wallpaper/pages/NewPage.dart';
import 'package:wallpaper/pages/SettingPage.dart';
import 'package:wallpaper/pages/SplashPage.dart';
import 'package:wallpaper/utils/event_bus.dart';

void main() async {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Halo-Wallpaper',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple.shade800),
        useMaterial3: true,
      ),
      home: const SplashPage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<Widget> bottomBarPages = [];
  final _pageController = PageController(initialPage: 0);
  final _controller = NotchBottomBarController(index: 0);

  @override
  void initState() {
    super.initState();
    bottomBarPages = [
      HomePage(
        changeTab: (tabIndex, categoryIndex) {
          setState(() {
            _controller.jumpTo(tabIndex);
            _pageController.jumpToPage(tabIndex);
            if (tabIndex == 1) {
              EventBus().emit(categoryIndex);
            }
          });
        },
      ),
      const NewPage(),
      const DiscoverPage(),
      const SettingPage()
    ];
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      resizeToAvoidBottomInset: true,
      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: List.generate(bottomBarPages.length, (index) => bottomBarPages[index]),
      ),
      bottomNavigationBar: AnimatedNotchBottomBar(
        notchBottomBarController: _controller,
        color: Colors.black38,
        showLabel: false,
        showBlurBottomBar: false,
        notchColor: Colors.white54,
        removeMargins: false,
        bottomBarWidth: 0,
        showShadow: false,
        durationInMilliSeconds: 200,
        bottomBarItems: const [
          BottomBarItem(
            inActiveItem: Icon(
              Icons.home_filled,
              color: Colors.white30,
            ),
            activeItem: Icon(
              Icons.home_filled,
              color: Colors.black54,
            ),
            itemLabel: 'Recommend',
          ),
          BottomBarItem(
            inActiveItem: Icon(
              Icons.star,
              color: Colors.white30,
            ),
            activeItem: Icon(
              Icons.star,
              color: Colors.black54,
            ),
            itemLabel: 'New',
          ),
          BottomBarItem(
            inActiveItem: Icon(
              Icons.travel_explore,
              color: Colors.white30,
            ),
            activeItem: Icon(
              Icons.travel_explore,
              color: Colors.black54,
            ),
            itemLabel: 'Bookmark',
          ),
          BottomBarItem(
            inActiveItem: Icon(
              Icons.settings,
              color: Colors.white30,
            ),
            activeItem: Icon(
              Icons.settings,
              color: Colors.black54,
            ),
            itemLabel: 'Setting',
          )
        ],
        onTap: (index) {
          // log('current selected index $index' as num);
          _pageController.jumpToPage(index);
        },
        kIconSize: 25,
        kBottomRadius: 50,
      ),
    );
  }
}
