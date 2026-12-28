import 'dart:core';

import 'package:fluentui_icons/fluentui_icons.dart';
import 'package:flutter/material.dart';
import 'package:tickets_app/base/res/media.dart';
import 'package:tickets_app/base/res/styles/app_styles.dart';
import 'package:tickets_app/base/utils/all_json.dart';
import 'package:tickets_app/base/widgets/ticket_view.dart';
import 'package:tickets_app/screens/home/hotel.dart';
import '../../base/widgets/app_double_text.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.bgColor,
      body: ListView(
        children: [
          const SizedBox(height: 40),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(
                //to put space between the 2 children(column/container)
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    // to align the start of the two texts
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Good Morning",
                          style: AppStyles.headLineStyle3
                              .copyWith(color: Colors.black)),
                      //to put space between the 2 texts using SizedBoxed widget
                      SizedBox(height: 5),
                      Text(
                        "Book Tickets",
                        style: AppStyles.headLineStyle1,
                      ),
                    ],
                  ),
                  Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        image:
                            DecorationImage(image: AssetImage(AppMedia.logo))),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Color(0xFFF4F6FD)),
                child: const Row(children: [
                  // decoration : BoxDecoration(
                  // padding: EdgeInsets.symmetric(horizontal: 20,vertical: 20),
                  Icon(FluentSystemIcons.ic_fluent_search_regular),
                  Text("search"),
                ]),
              ),
              const SizedBox(height: 20),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                AppDoubleText(
                  bigText: 'Upcoming Flights               ',
                  smallText: 'view all',
                  func: () => {Navigator.pushNamed(context, "all_tickets")},
                ),
              ]),
              const SizedBox(height: 20),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Container(
                  child: Row(

                    children: ticketList
                        .map((singleTicket) => TicketView(
                              ticket: singleTicket,
                            ))
                        .toList(),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(children: [
                AppDoubleText(
                  bigText: 'Hotels                                  ',
                  smallText: 'View all',
                  func: () => {Navigator.pushNamed(context, "all_tickets")},
                )
              ]),
              const SizedBox(height: 20),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: hotelList
                  .take(3)
                      .map((singleHotel) => Hotel(
                            hotel: singleHotel,
                          ))
                      .toList(),
                ),
              )
            ]),
          ),
        ],
      ),
    );
  }
}
