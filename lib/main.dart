import 'package:flutter/material.dart';
import 'package:tickets_app/base/bottom_bar.dart';
import 'package:tickets_app/screens/home/all_tickets.dart';
//import 'package:flutter/bottom_bar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  //get title => null;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      routes: {
        "/": (context)=> BottomNavBar(),
        "all_tickets": (context) => AllTickets()
      },

    );
  }
}



