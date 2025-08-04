import 'package:flutter/material.dart';

class OnBoardingIndicator extends StatelessWidget {

  final double marginEnd;
  final bool selected;

  OnBoardingIndicator({
    this.marginEnd = 0,
    required this.selected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 10,
      width: 20,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: selected? Colors.blue: Colors.grey,
      ),
      margin: EdgeInsetsDirectional.only(end: marginEnd),
    );
  }
}
