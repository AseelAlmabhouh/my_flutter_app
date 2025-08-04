import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 20),
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Most Selling',
                style: TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: const Text(
                  'Veiw All',
                  style: TextStyle(
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          ),
        ),
        ConstrainedBox(
          constraints: const BoxConstraints(
            minHeight: 10,
            maxHeight: 252,
            minWidth: double.infinity,
          ),
          child: GridView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 1,
              mainAxisSpacing: 19,
              childAspectRatio: 212 / 141,
            ),
            itemBuilder: (context, index) {
              return const Card(
                elevation: 5,
              );
            },
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Most Selling',
                style: TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: const Text(
                  'Veiw All',
                  style: TextStyle(
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          ),
        ),
        ConstrainedBox(
          constraints: const BoxConstraints(
            minHeight: 10,
            maxHeight: 252,
            minWidth: double.infinity,
          ),
          child: GridView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 1,
              mainAxisSpacing: 19,
              childAspectRatio: 212 / 141,
            ),
            itemBuilder: (context, index) {
              return const Card(
                elevation: 5,
              );
            },
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        ListView.builder(
          itemCount: 10,
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemBuilder: (context, index) {
            return const ListTile(
              leading: Icon(Icons.person),
              title: Text('Title'),
              subtitle: Text('SubTitle'),
            );
          },
        )
      ],
    );
  }
}

/*
Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 15),
      child: ListView(
        shrinkWrap: true,
        scrollDirection: Axis.vertical,
        children: const [
          ListTile(
            leading: Icon(Icons.person),
            title: Text('Title'),
            subtitle: Text('SubTitle'),
          ),
          ListTile(
            leading: Icon(Icons.person),
            title: Text('Title'),
            subtitle: Text('SubTitle'),
          ),
          ListTile(
            leading: Icon(Icons.person),
            title: Text('Title'),
            subtitle: Text('SubTitle'),
          ),
          ListTile(
            leading: Icon(Icons.person),
            title: Text('Title'),
            subtitle: Text('SubTitle'),
          ),
          ListTile(
            leading: Icon(Icons.person),
            title: Text('Title'),
            subtitle: Text('SubTitle'),
          ),
          ListTile(
            leading: Icon(Icons.person),
            title: Text('Title'),
            subtitle: Text('SubTitle'),
          ),
        ],
      ),
    );
 */
