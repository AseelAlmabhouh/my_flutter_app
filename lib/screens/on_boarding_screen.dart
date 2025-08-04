import 'package:flutter/material.dart';
import 'package:ui_training_app/widgets/on_boarding_content.dart';
import 'package:ui_training_app/widgets/on_boarding_indicator.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {

  int _currentPage = 0;
  late PageController _pageController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Align(
            alignment: AlignmentDirectional.topEnd,
            child: Visibility(
              visible: _currentPage < 2,
              maintainState: true,
              maintainSize: true,
              maintainAnimation: true,
              child: TextButton(
                onPressed: () {
                  _pageController.animateToPage(
                    2,
                    duration: const Duration(seconds: 1),
                    curve: Curves.easeInOut,
                  );
                },
                child: const Text('Skip'),
              ),
            ),
          ),
          ConstrainedBox(
            constraints: const BoxConstraints(
              minWidth: 0,
              maxWidth: double.infinity,
              minHeight: 0,
              maxHeight: 550,
            ),
            child: PageView(
              controller: _pageController,
              scrollDirection: Axis.horizontal,
              onPageChanged: (value) {
                setState(() {
                  _currentPage = value;
                });
              },
              children: [
                OnBoardingContent(
                  title: 'What is Lorem Ipsum?',
                  subTitle:
                      'Lorem Ipsum is simply dummy text of the printing and typesetting industry',
                ),
                OnBoardingContent(
                  title: 'Why do we use it?',
                  subTitle:
                      'It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout',
                ),
                OnBoardingContent(
                  title: 'Where does it come from?',
                  subTitle:
                      'Contrary to popular belief, Lorem Ipsum is not simply random text',
                ),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                color: _currentPage == 0 ? Colors.grey : Colors.black,
                onPressed: () {
                  _pageController.previousPage(
                    duration: const Duration(seconds: 1),
                    curve: Curves.easeIn,
                  );
                },
                icon: const Icon(Icons.arrow_back_ios),
              ),
              Visibility(
                visible: _currentPage < 2,
                child: IconButton(
                  onPressed: () {
                    _pageController.nextPage(
                      duration: const Duration(seconds: 1),
                      curve: Curves.easeIn,
                    );
                  },
                  icon: const Icon(
                    Icons.arrow_forward_ios,
                  ),
                ),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              OnBoardingIndicator(
                selected: _currentPage == 0,
                marginEnd: 5,
              ),
              OnBoardingIndicator(
                selected: _currentPage == 1,
                marginEnd: 5,
              ),
              OnBoardingIndicator(selected: _currentPage == 2),
            ],
          ),
          const SizedBox(
            height: 20,
          ),
          Visibility(
            visible: _currentPage == 2,
            maintainAnimation: true,
            maintainSize: true,
            maintainState: true,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/login_screen');
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text(
                  'START',
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
