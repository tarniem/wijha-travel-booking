import 'package:flutter/material.dart';
import 'package:tickets_app/base/res/media.dart';
import 'package:tickets_app/base/res/styles/app_styles.dart';
import 'package:tickets_app/base/widgets/app_double_text.dart';
import 'package:tickets_app/screens/search/widgets/app_ticket_tabs.dart';
import 'package:tickets_app/screens/widgets/app_text_icon.dart';
import 'package:tickets_app/screens/widgets/find_tickets.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppStyles.bgColor,
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        children: [
          SizedBox(height: 40),
          Text(
            "What are\nYou Looking for ?",
            style: AppStyles.headLineStyle1.copyWith(fontSize: 35),
          ),
          SizedBox(height: 20),
          AppTicketTabs(text1: "Airline Tickets",text2: "Hotels"),
          SizedBox(height: 20),
          AppTextIcon(icon: Icons.flight_takeoff_rounded, text: "Departure"),
          SizedBox(height: 20),
          AppTextIcon(icon: Icons.flight_land_rounded, text: "Arrival"),
          SizedBox(height: 25),
          FindTickets(),
          const SizedBox(height: 20),
          Row(children: [
            AppDoubleText(
              bigText: 'Upcoming Flights               ',
              smallText: 'View all',
              func: () => {Navigator.pushNamed(context, "all_tickets")},
            )
          ]),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              Container(

                height: 450,
                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                width: size.width * .42,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade200,
                      blurRadius: 1,
                      spreadRadius: 2,
                    )
                  ],
                ),
                child: Column(
                  children: [
                    Container(
                        height: 190,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          image: DecorationImage(
                            image: AssetImage(AppMedia.planeSits),
                            fit: BoxFit.cover,
                          ),
                        )),
                    SizedBox(height: 12,),
                    Text("20% Discount on the early booking of this flight,Don't miss",
                    style: AppStyles.headLineStyle2,),
                  ],
                ),
              ),
              //SizedBox(width:10),
              Column(crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(

                    children: [
                      Container(

                        height: 220,
                        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                        width: size.width * .44,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Color(0xFF3AB8B8),

                        ),
                        child: Column(

                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Discount\nFor Survey",
                              style: AppStyles.headLineStyle2.copyWith(
                                  fontWeight: FontWeight.bold,color:Colors.white),),
                            SizedBox(height: 10,),
                            Text("Take survey about our services and get discount!",
                              style: AppStyles.headLineStyle2.copyWith(
                                  fontWeight: FontWeight.w500,color:Colors.white,
                              fontSize: 18),)
                          ],
                        ),

                      ),

                      Positioned(
                        right: -45,
                        top: -40,
                        child:
                      Container(
                        padding: EdgeInsets.all(30),
                        decoration: BoxDecoration(

                          shape: BoxShape.circle,
                          border: Border.all(
                            width: 14,
                            color: AppStyles.halfCircleColor,
                          ),

                        ),
                      ),
                      ),
                    ],
                  ),
                  SizedBox(height:10),
                  Container(
                    height: 220,
                    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                    width: size.width * .44,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      color: Color(0xFFEC6545),

                    ),
                    child:
                    Column(
                      children: [
                        Text("Take Love!",
                        style: AppStyles.headLineStyle2.copyWith(color: Colors.white),),
                        RichText(
                          text: TextSpan(

                          children:[
                            TextSpan(
                            text: '😍',style: TextStyle(fontSize: 50),

                          ),
                            TextSpan(
                              text: '❤',style: TextStyle(fontSize: 50),

                            ),
                            TextSpan(
                              text: '😘',style: TextStyle(fontSize: 50),

                            )
                        ])
                        ),
                      ],
                    ),
                  )
                ],


              )
            ],
          )
        ],
      ),
    );
  }
}
