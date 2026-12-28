import 'package:flutter/material.dart';

class BigDot extends StatelessWidget {
  final bool? isColor;
  const BigDot({super.key,this.isColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(3),
      decoration: BoxDecoration(
        //borderRadius: BorderRadius.all(20),

          shape: BoxShape.circle,
        border: Border.all(color: isColor==null?Colors.white:Color(0xFF8ACCF7),width: 2.5)
      ),

    );
  }
}
