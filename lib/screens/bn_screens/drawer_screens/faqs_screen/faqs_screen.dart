import 'package:flutter/material.dart';
import 'package:ui_training_app/screens/bn_screens/drawer_screens/faqs_screen/general_questions_screen.dart';
import 'package:ui_training_app/screens/bn_screens/drawer_screens/faqs_screen/usage_questions_screen.dart';

class FaqsScreen extends StatefulWidget {
  const FaqsScreen({super.key});

  @override
  State<FaqsScreen> createState() => _FaqsScreenState();
}

class _FaqsScreenState extends State<FaqsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _tabController = TabController(length: 8, vsync: this);
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('FAQs'),
        bottom: TabBar(
          isScrollable: true,
          indicatorColor: Colors.orange,
          indicatorWeight: 3,
          indicatorSize: TabBarIndicatorSize.tab,

          // labelColor: Colors.orange,
          // unselectedLabelColor: Colors.green,

          // indicator: BoxDecoration(
          //   color: Color(0xFFFAFAFA),
          //   border: Border.all(
          //     color: Color(0xFF586BCA).withAlpha(64),
          //     width: 3,
          //   ),
          //   borderRadius: BorderRadius.only(
          //     topLeft: Radius.circular(10),
          //     topRight: Radius.circular(10),
          //   ),
          // ),

          onTap: (int selectedTabIndex) {
            print('Tab Index: $selectedTabIndex');
          },
          controller: _tabController,
          tabs: const [
            Tab(text: 'General'),
            Tab(text: 'Usage'),
            Tab(text: 'General'),
            Tab(text: 'Usage'),
            Tab(text: 'General'),
            Tab(text: 'Usage'),
            Tab(text: 'General'),
            Tab(text: 'Usage'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          GeneralQuestionsScreen(),
          UsageQuestionsScreen(),
          GeneralQuestionsScreen(),
          UsageQuestionsScreen(),
          GeneralQuestionsScreen(),
          UsageQuestionsScreen(),
          GeneralQuestionsScreen(),
          UsageQuestionsScreen(),
        ],
      ),
    );
  }
}
