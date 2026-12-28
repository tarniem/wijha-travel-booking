import 'dart:core';

import 'package:flutter/material.dart';
import 'package:tickets_app/base/res/styles/app_styles.dart';

class AppColumnTextLayout extends StatelessWidget {

  const AppColumnTextLayout({super.key,required this.topText,
    required this.bottomText, this.isColor,this.align=CrossAxisAlignment.start});
  final String topText;
  final String bottomText;
  final CrossAxisAlignment align;
  final bool? isColor;
  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Text(
          topText, style: AppStyles.headLineStyle5,
        textAlign: TextAlign.start,
      ),
      const SizedBox(height: 20,),
       Text(bottomText, style: AppStyles.headLineStyle6,
         textAlign: TextAlign.start,
       ),

    ],);
  }
}
