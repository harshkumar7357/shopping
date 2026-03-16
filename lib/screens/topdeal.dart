import 'package:eckart_clone/admin/admin_page.dart';
import 'package:flutter/material.dart';

class TopDealPage extends StatefulWidget {
  const TopDealPage({super.key});

  @override
  State<TopDealPage> createState() => _TopDealPageState();
}

class _TopDealPageState extends State<TopDealPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Center(child: Text("Top Deal Page"),),
        ElevatedButton(onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>AdminPage()));
        }, child: Text("way to admin"))
      ],
    ),);
  }

}
