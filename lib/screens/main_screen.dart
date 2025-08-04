import 'package:flutter/material.dart';
import 'package:ui_training_app/models/bn_screen.dart';
import 'package:ui_training_app/screens/bn_screens/article_screen.dart';
import 'package:ui_training_app/screens/bn_screens/favorite_screen.dart';
import 'package:ui_training_app/screens/bn_screens/home_screen.dart';
import 'package:ui_training_app/screens/bn_screens/settings_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {

  int _currentIndex = 0;

  final List<BnScreen> _bnScreens = <BnScreen>[
    BnScreen(title: 'Home', widget: const HomeScreen()),
    BnScreen(title: 'Favorite', widget: const FavoriteScreen()),
    BnScreen(title: 'Articles', widget: const ArticleScreen()),
    BnScreen(title: 'Settings', widget: const SettingsScreen()),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(_bnScreens[_currentIndex].title),
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            UserAccountsDrawerHeader(
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(10),
                  bottomRight: Radius.circular(10),
                ),
                gradient: LinearGradient(
                  colors: [
                    Colors.blue.shade200,
                    Colors.blue.shade700,
                  ],
                ),
              ),
              currentAccountPicture: const CircleAvatar(),
              currentAccountPictureSize: const Size(77, 77),
              otherAccountsPictures: const [
                CircleAvatar(),
                CircleAvatar(),
                CircleAvatar(),
              ],
              accountName: const Text('elancer'),
              accountEmail: const Text('flutter@elancer.com'),
            ),
            ListTile(
              onTap: () {
                Navigator.pop(context);
                Future.delayed(const Duration(microseconds: 500),(){
                  Navigator.pushNamed(context, '/info_screen');
                });
              },
              leading: const Icon(Icons.info),
              title: const Text('Info'),
              subtitle: const Text('Info about app'),
              trailing: const Icon(Icons.arrow_forward_ios),
            ),
            ListTile(
              onTap: () {
                Navigator.pop(context);
                Future.delayed(const Duration(microseconds: 500),(){
                  Navigator.pushNamed(context, '/faqs_screen');
                });
              },
              leading: const Icon(Icons.question_answer),
              title: const Text('FAQs'),
              subtitle: const Text('Frequently asked questions'),
              trailing: const Icon(Icons.arrow_forward_ios),
            ),
            Divider(
              thickness: 1,
              endIndent: 35,
              color: Colors.grey.shade400,
            ),
            ListTile(
              onTap: () {
                Navigator.pop(context);
                Future.delayed(const Duration(microseconds: 500),(){
                  Navigator.pushNamedAndRemoveUntil(
                      context, '/login_screen', (route) => false
                  );
                });
              },
              leading: const Icon(Icons.logout),
              title: const Text('Logout'),
              subtitle: const Text('Waiting your return'),
              // trailing: const Icon(Icons.arrow_forward_ios),
            ),
          ],
        ),
      ),
      body: _bnScreens[_currentIndex].widget,
      bottomNavigationBar: BottomNavigationBar(
        onTap: (value) {
          setState(() {
            _currentIndex = value;
          });
        },
        currentIndex: _currentIndex,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        backgroundColor: Colors.white,
        elevation: 10,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue,
        selectedIconTheme: IconThemeData(color: Colors.blue.shade700),
        unselectedItemColor: Colors.grey,
        unselectedIconTheme: IconThemeData(
          color: Colors.grey.shade700,
        ),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
              icon: Icon(Icons.favorite_outline),
              activeIcon: Icon(Icons.favorite),
              label: 'Favorite'),
          BottomNavigationBarItem(
              icon: Icon(Icons.article_outlined),
              activeIcon: Icon(Icons.article),
              label: 'Article'),
          BottomNavigationBarItem(
              icon: Icon(Icons.settings_outlined),
              activeIcon: Icon(Icons.settings),
              label: 'Settings,'),
        ],
      ),
    );
  }
}
