import 'package:flutter/material.dart';

class LoginGradient extends StatelessWidget{
  final Widget child;

  const LoginGradient({super.key,required this.child});
  @override
  Widget build(BuildContext context){
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            
            Color(0xfffdc160),
            Color(0xfff68690),
            Color(0xffc57cdb)
            //
            // Color(0xff3B82F6),
            // Color(0xff8A5CFF)
          ],
          begin: Alignment.topCenter,
          end:Alignment.bottomCenter,
        ),

      ),
      child: child,
    );
  }
}