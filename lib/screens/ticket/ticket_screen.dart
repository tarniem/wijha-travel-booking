import 'package:barcode_widget/barcode_widget.dart';
import 'package:flutter/material.dart';
import 'package:tickets_app/base/res/media.dart';
import 'package:tickets_app/base/res/styles/app_styles.dart';
import 'package:tickets_app/base/utils/all_json.dart';
import 'package:tickets_app/base/widgets/app_column_text_layout.dart';
import 'package:tickets_app/base/widgets/app_layoutBuilder_widgets.dart';
import 'package:tickets_app/base/widgets/ticket_view.dart';
import 'package:tickets_app/screens/search/widgets/app_ticket_tabs.dart';
import 'package:tickets_app/screens/search/widgets/ticket_positioned_circle.dart';

class TicketScreen extends StatelessWidget {
  const TicketScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.bgColor,
      body: Stack(
        children: [
          ListView(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            children: [
              SizedBox(height: 40),
              Text(
                "Tickets",
                style: AppStyles.headLineStyle1.copyWith(color: Colors.black),
              ),
              SizedBox(height: 20),
              AppTicketTabs(text1: "Upcoming", text2: "Previous"),
              SizedBox(height: 20),
              Container(
                //padding: EdgeInsets.only(left: 16),
                margin: EdgeInsets.symmetric(horizontal: 16),
                height: 158,
                child: TicketView(
                  ticket: ticketList[0],
                  wholeScreen: true,
                  isColor: true,
                  isColorS: true,
                ),
              ),
              SizedBox(height: 1),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 20),
                margin: EdgeInsets.symmetric(horizontal: 15),
                decoration: BoxDecoration(
                  color: AppStyles.ticketWhite,
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppColumnTextLayout(
                          topText: "Flutter DB",
                          bottomText: "Passenger",
                          // alignment: CrossAxisAlignment.start,

                          isColor: true,
                        ),
                        AppColumnTextLayout(
                          topText: "1441121",
                          bottomText: "Passport",
                          //alignment: CrossAxisAlignment.start,
                          isColor: true,
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    AppLayoutBuilderWidgets(
                      //isColor: true,
                      randomDivider: 15,
                      width: 5,
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppColumnTextLayout(
                          topText: "231 7656775",
                          bottomText: "Number of E-tickets",
                          isColor: true,
                          align: CrossAxisAlignment.start,
                        ),
                        AppColumnTextLayout(
                          topText: "B1441121",
                          bottomText: "Booking code",
                          isColor: true,
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    AppLayoutBuilderWidgets(
                      isColor: true,
                      randomDivider: 15,
                      width: 5,
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Column(
                              children: [
                                Row(
                                  children: [
                                    Container(
                                        //ممكن بس نعمل SCALE
                                        height: 50,
                                        width: 50,
                                        child: Image.asset(AppMedia.visaCard)),
                                    Text(
                                      " *** 2462",
                                      style: AppStyles.headLineStyle5,
                                    )
                                  ],
                                ),
                                Text(
                                  "Payment method",
                                  style: AppStyles.headLineStyle6,
                                )
                              ],
                            )
                          ],
                        ),
                        AppColumnTextLayout(
                          topText: "\$299.99",
                          bottomText: "Price",
                          //alignment: CrossAxisAlignment.start,
                          isColor: true,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
          SizedBox(height: 1),

          //BOTTOM OF THE TICKET SECTION
              Container(
                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 20),
                  margin: EdgeInsets.symmetric(horizontal: 15),
                decoration: BoxDecoration(
                color: AppStyles.ticketWhite,
                borderRadius: BorderRadius.only(
                    bottomRight: Radius.circular(21),
                    bottomLeft: Radius.circular(21)),),
                  child:Container(
                      decoration: BoxDecoration(
                        //color: AppStyles.ticketOrange,
                        ),
                    height: 60,
                    child: ClipRRect(

                    borderRadius: BorderRadius.circular(15),
                      child: BarcodeWidget( barcode: Barcode.code128(), data: 'www.ticket.com',
                      drawText: false,
                      color: AppStyles.textColor,
                      width: double.infinity,),

                    ),

                  )


              ),
              SizedBox(height: 20),
              Container(
                //padding: EdgeInsets.only(left: 16),
                margin: EdgeInsets.symmetric(horizontal: 16),
                height: 161,
                child: TicketView(
                  ticket: ticketList[0],
                  wholeScreen: true,

                ),
              ),

              ],
          ),
          TicketPositionedCircle(position: true),
          TicketPositionedCircle(position: false),

        ],
      ),

    );
  }
}
