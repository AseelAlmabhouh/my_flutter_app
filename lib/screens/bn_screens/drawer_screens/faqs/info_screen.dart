import 'package:flutter/material.dart';

class InfoScreen extends StatefulWidget {
  const InfoScreen({super.key});

  @override
  State<InfoScreen> createState() => _InfoScreenState();
}

class _InfoScreenState extends State<InfoScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedIndex = 0;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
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
        title: const Text('Info'),
      ),
      body: ListView(
        // padding: EdgeInsets.only(top: 50),
        children: [
          const CircleAvatar(
            radius: 50,
            backgroundColor: Colors.blue,
          ),
          TabBar(
            onTap: (int value) {
              setState(() {
                _selectedIndex = value;
              });
            },
            controller: _tabController,
            labelColor: Colors.blue,
            tabs: const [
              Tab(text: 'App'),
              Tab(text: 'Company'),
            ],
          ),
          IndexedStack(
            index: _selectedIndex,
            children: [
              Visibility(
                visible: _selectedIndex == 0,
                child: ListView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: 10,
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: const Icon(Icons.question_answer),
                      title: Text('App Question $index'),
                      subtitle: const Text('Answer'),
                    );
                  },
                ),
              ),
              Visibility(
                visible: _selectedIndex == 1,
                child: ListView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: 10,
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: const Icon(Icons.question_answer),
                      title: Text('Company Question $index'),
                      subtitle: const Text('Answer'),
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
