import 'package:flutter/material.dart';
import 'package:ticket_app/base/res/styles/app_styles.dart';

class AllTicketsScreen extends StatelessWidget {
  const AllTicketsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.bgColor,
      appBar: AppBar(
        backgroundColor: AppStyles.bgColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "All Tickets",
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        children: [
          _buildTicketCard("DK", "Dhaka", "GZ", "Guangzhou", "4H 20M", "12 MAY", "11:00 AM", "55"),
          const SizedBox(height: 15),
          _buildTicketCard("NYC", "New-York", "BJ", "Beijing", "9H 35M", "11 MAY", "10:00 AM", "53"),
          const SizedBox(height: 15),
          _buildTicketCard("DK", "Dhaka", "SH", "Shanghai", "4H 20M", "10 MAY", "09:00 AM", "45"),
          const SizedBox(height: 15),
          _buildTicketCard("Ch", "Chongdu", "GZ", "Guangzhou", "2H 20M", "2 MAY", "11:00 AM", "50"),
        ],
      ),
    );
  }

  Widget _buildTicketCard(String fromCode, String fromCity, String toCode, String toCity, String duration, String date, String time, String number) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white,
      ),
      child: Column(
        children: [
          // Top Blue Section
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: AppStyles.primaryColor,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(fromCode, style: AppStyles.headlineThree),
                    Text(fromCity, style: AppStyles.textStyleSmall),
                  ],
                ),
                Row(
                  children: const [
                    Icon(Icons.circle_outlined, color: Colors.white, size: 12),
                    SizedBox(width: 10),
                    Icon(Icons.flight, color: Colors.white, size: 20),
                    SizedBox(width: 10),
                    Icon(Icons.circle_outlined, color: Colors.white, size: 12),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(toCode, style: AppStyles.headlineThree),
                    Text(toCity, style: AppStyles.textStyleSmall),
                  ],
                ),
              ],
            ),
          ),

          // Dashed Line & Red Section
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                decoration: const BoxDecoration(
                  color: AppStyles.ticketRed,
                  borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(date, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                        const Text("DATE", style: AppStyles.textStyleSmall),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(time, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                        const Text("Departure time", style: AppStyles.textStyleSmall),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(number, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                        const Text("Number", style: AppStyles.textStyleSmall),
                      ],
                    ),
                  ],
                ),
              ),

              // Dashed Line Overlay
              Positioned(
                top: 0, left: 10, right: 10,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return Row(
                      children: List.generate(
                        (constraints.constrainWidth() / 8).floor(),
                            (index) => Expanded(
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 2),
                            height: 1.5,
                            color: Colors.white.withOpacity(0.5),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}