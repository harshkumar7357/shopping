import 'package:flutter/material.dart';

class AppGradient extends StatelessWidget{
  final Widget child;

  const AppGradient({super.key,required this.child});
  @override
  Widget build(BuildContext context){
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
          // Color(0xffFFF2D0),
          // Color(0xffffffff),
          // Color(0xfff64f59),
          //   Color(0xff9d80cb),
            Color(0xfff6c4ed),
            Color(0xfff7c2e6)
        ],
        begin: Alignment.centerLeft,
            end:Alignment.centerRight,
        ),

      ),
      child: child,
    );
  }
}