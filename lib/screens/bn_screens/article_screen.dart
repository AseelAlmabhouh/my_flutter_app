import 'package:flutter/material.dart';

class ArticleScreen extends StatefulWidget {
  const ArticleScreen({super.key});

  @override
  State<ArticleScreen> createState() => _ArticleScreenState();
}

class _ArticleScreenState extends State<ArticleScreen> {
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemBuilder: (context, index) {
        return ListTile(
          leading: const Icon(Icons.article_outlined),
          title: Text('Article No $index'),
          subtitle: Text('Details: Article No. $index'),
        );
      },
      separatorBuilder: (context, index) {
        return const Divider(
          indent: 20,
          endIndent: 20,
          thickness: 1,
          color: Colors.black,
        );
      },
      itemCount: 10,
    );
  }
}

/*
    return ListView.builder(
      itemCount: 10,
      itemBuilder: (context, index){
      return ListTile(
        leading: Icon(Icons.article_outlined),
        title: Text('Article No $index'),
        subtitle: Text('Details: Article No. $index'),
      );
    },);
 */
