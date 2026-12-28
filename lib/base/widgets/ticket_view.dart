import 'package:flutter/material.dart';
import 'package:tickets_app/base/res/styles/app_styles.dart';
import 'package:tickets_app/base/widgets/app_layoutBuilder_widgets.dart';
import 'package:tickets_app/base/widgets/big_dot.dart';
import 'package:tickets_app/base/widgets/text_type4.dart';

class TicketView extends StatelessWidget {
  final Map<String, dynamic> ticket;
  final bool wholeScreen;
  final bool? isColor;
  final bool? isColorS;
  const TicketView(
      {super.key,
      required this.ticket,
      this.wholeScreen = false,
      this.isColor,
      this.isColorS});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return SizedBox(
      width: size.width * .85,
      height: 165,
      child: Container(
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.only(right: wholeScreen == true ? 0 : 16),
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isColor == null
                    ? AppStyles.ticketBlue
                    : AppStyles.ticketWhite,
                borderRadius: BorderRadius.only(
                    topRight: Radius.circular(21),
                    topLeft: Radius.circular(21)),
              ),
              child: Column(
                children: [
                  Row(
                      //mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(ticket["from"]["code"],
                            style: isColorS == null
                                ? AppStyles.headLineStyle3
                                    .copyWith(color: Colors.white)
                                : AppStyles.headLineStyle5),
                        Expanded(child: Container()),
                        BigDot(isColor: isColor),
                        Expanded(
                          child: Stack(
                            //عشان نخت وجت فوق بعض
                            children: [
                              const SizedBox(
                                height: 24, //ينزل النقاط تحت
                                child: AppLayoutBuilderWidgets(
                                  isColor: true,
                                  randomDivider: 6,
                                ),
                              ),
                              Center(
                                child: Transform.rotate(
                                    angle: 1.57,
                                    child: Icon(
                                      Icons.local_airport_rounded,
                                      color: isColorS == null
                                          ? Colors.white
                                          : Color(0xFF8ACCF7),
                                    )),
                              ),
                            ],
                          ),
                        ),
                        BigDot(isColor: isColor),
                        Expanded(child: Container()),
                        Text(ticket["to"]["code"],
                            style: isColorS == null
                                ? AppStyles.headLineStyle3
                                    .copyWith(color: Colors.white)
                                : AppStyles.headLineStyle5),
                      ]),
                  SizedBox(
                    height: 3,
                  ),
                  Row(
                    //mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: 100,
                        child: Text(ticket["from"]["name"],
                            style: isColorS == null
                                ? AppStyles.headLineStyle4
                                    .copyWith(color: Colors.white)
                                : AppStyles.headLineStyle6),
                      ),
                      Expanded(child: Container()),
                      Text(ticket["flying_time"],
                          style: isColorS == null
                              ? AppStyles.headLineStyle4
                                  .copyWith(color: Colors.white)
                              : AppStyles.headLineStyle6),
                      Expanded(child: Container()),
                      SizedBox(
                        width: 100,
                        child: Text(ticket["to"]["name"],
                            textAlign: TextAlign.end,
                            style: isColorS == null
                                ? AppStyles.headLineStyle4
                                    .copyWith(color: Colors.white)
                                : AppStyles.headLineStyle6),
                      ),
                    ],
                  ),
                ],
              ),
            ), //ticket_blue
            Container(
              //padding: EdgeInsets.all(),
              margin: EdgeInsets.only(right: wholeScreen == true ? 0 : 16),
              color: isColorS == null
                  ? AppStyles.ticketOrange
                  : AppStyles.ticketWhite,
              //width: size.width * .85,

              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 20,
                    width: 10,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color:
                            isColor == null ? Colors.white : AppStyles.bgColor,
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(10),
                          bottomRight: Radius.circular(10),
                        ),
                      ),
                    ),
                  ),
                  Expanded(

                      child: AppLayoutBuilderWidgets(
                    isColor: isColor,
                    randomDivider: 20,
                    width: 8,
                  )),
                  SizedBox(
                    height: 20,
                    width: 10,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color:
                            isColor == null ? Colors.white : AppStyles.bgColor,
                        //color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(10),
                          bottomLeft: Radius.circular(10),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.all(12),
              margin: EdgeInsets.only(right: wholeScreen == true ? 0 : 16),
              //margin: EdgeInsets.only(right: 16),
              decoration: BoxDecoration(
                color: isColorS == null
                    ? AppStyles.ticketOrange
                    : AppStyles.ticketWhite,
                borderRadius: BorderRadius.only(
                    bottomRight: Radius.circular(10),
                    bottomLeft: Radius.circular(10)),
              ),
              child: Column(
                children: [
                  Row(
                      //mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: 100,
                          child: Text(ticket["flying_time"],
                              style: isColorS == null
                                  ? AppStyles.headLineStyle3
                                      .copyWith(color: Colors.white)
                                  : AppStyles.headLineStyle5),
                        ),
                        Expanded(child: Container()),
                        Text(ticket["departure_time"],
                            style: isColorS == null
                                ? AppStyles.headLineStyle3
                                    .copyWith(color: Colors.white)
                                : AppStyles.headLineStyle5),
                        Expanded(child: Container()),
                        SizedBox(
                          width: 80,
                          child: Text(ticket["number"].toString(),
                              textAlign: TextAlign.end,
                              style: isColorS == null
                                  ? AppStyles.headLineStyle3
                                      .copyWith(color: Colors.white)
                                  : AppStyles.headLineStyle5),
                        ),
                      ]),
                  Row(//mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                    SizedBox(
                        width: 80,
                        child: TextType4(
                          isColor: isColor,
                          text: "Date",
                          align: TextAlign.start,
                        )),
                    Expanded(child: Container()),
                    TextType4(
                      isColor: isColor,
                      text: "Departure time",
                      align: TextAlign.center,
                    ),
                    Expanded(child: Container()),
                    SizedBox(
                        width: 80,
                        child: TextType4(
                          isColor: isColor,
                          text: "Number",
                          align: TextAlign.end,
                        )),
                  ]),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
