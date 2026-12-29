import 'package:flutter/material.dart';
import 'package:tickets_app/base/res/styles/app_styles.dart';

class AppLayoutBuilderWidgets extends StatelessWidget {
  final int randomDivider;
  final double width;
  final bool? isColor;

  const AppLayoutBuilderWidgets({
    super.key,
    required this.randomDivider,
    this.width = 3,
    this.isColor
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        return Flex(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          direction: Axis.horizontal,
          children: List.generate(
            (constraints.constrainWidth() / randomDivider).floor(),
                (index) => SizedBox(
              width: width,
              height: 1,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  // Premium Logic:
                  // If isColor is true (Light Theme), use Soft Sand.
                  // If isColor is false/null (Dark Theme), use a subtle white opacity.
                  color: (isColor ?? false)
                      ? AppStyles.sand
                      : Colors.white.withOpacity(0.3),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}