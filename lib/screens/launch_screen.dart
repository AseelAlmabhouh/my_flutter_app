import 'package:flutter/material.dart';

class LaunchScreeen extends StatefulWidget {
  const LaunchScreeen({super.key});

  @override
  State<LaunchScreeen> createState() => _LaunchScreeenState();
}

class _LaunchScreeenState extends State<LaunchScreeen> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(const Duration(seconds: 3),(){
      Navigator.pushReplacementNamed(context, '/on_boarding_screen');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        alignment: AlignmentDirectional.center,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: AlignmentDirectional.topStart,
            end: AlignmentDirectional.bottomEnd,
            colors: [
              Colors.blue.shade700,
              Colors.orange.shade700,
            ]
          )
        ),
        child: const Text(
            'UI App',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            fontFamily: 'Amiri',
          ),
        ),
      ),
    );
  }
}
