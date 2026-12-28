import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../base/res/styles/app_styles.dart';

class TicketPositionedCircle extends StatelessWidget {
  const TicketPositionedCircle({super.key, this.position});
  final bool? position;
  @override
  Widget build(BuildContext context) {
    return Positioned(
        top:243
        ,
        left: position==true?22:null,
        right: position==false?22:null,

        child: Container(
          padding: EdgeInsets.all(3),
          decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(width: 2)
          ),
          child: CircleAvatar(
            maxRadius: 4,
            backgroundColor: AppStyles.textColor,
          ),
        ));
  }
}
