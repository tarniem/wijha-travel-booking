import 'package:flutter/material.dart';
import 'package:tickets_app/base/utils/all_json.dart';
import 'package:tickets_app/base/widgets/ticket_view.dart';

class AllTickets extends StatelessWidget {
  const AllTickets({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("all tickets"),
      ),
      body:
      ListView(
        children: [ SingleChildScrollView(

            child: Column(
              children:
              ticketList.map((singleTicket) => TicketView(ticket:singleTicket,wholeScreen: true,)).toList(),

            )
        ),
      ]),
    );
  }
}
