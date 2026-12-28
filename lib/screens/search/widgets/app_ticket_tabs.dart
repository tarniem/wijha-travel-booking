import 'package:flutter/material.dart';

class AppTicketTabs extends StatelessWidget {
  const AppTicketTabs ({super.key,required this.text1,required this.text2});

final String text1;
  final String text2;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        color: Color(0xFFF4F6FD),
      ),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.horizontal(left: Radius.circular(50)),
              color: Colors.white,
            ),
            padding: EdgeInsets.symmetric(vertical: 7),
            width: size.width * .44,
            child: Center(child: Text(text1)),
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.horizontal(right: Radius.circular(50)),
              color: Colors.transparent,
            ),
            padding: EdgeInsets.symmetric(vertical: 7),
            width: size.width * .44,
            child: Center(child: Text(text2)),
          ),
        ],
      ),
    );
  }
}
