import 'package:flutter/material.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:ticket_app/base/res/media.dart';
import 'package:ticket_app/base/res/styles/app_styles.dart';
import 'package:ticket_app/base/widgets/app_double_text.dart';
import 'package:ticket_app/screens/all_hotels_screen.dart';
import 'package:ticket_app/screens/all_tickets_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.bgColor,
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text("Good morning", style: AppStyles.headlineOne),
                  SizedBox(height: 5),
                  Text("Book Tickets", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Color(0xFF1E1E1E))),
                ],
              ),
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  image: const DecorationImage(
                    image: AssetImage(AppMedia.logo),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),

          // Search Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.white,
            ),
            child: Row(
              children: const [
                Icon(FluentIcons.search_24_regular, color: Color(0xFFBFC205), size: 20),
                SizedBox(width: 10),
                Text("Search", style: TextStyle(color: Colors.grey, fontSize: 15)),
              ],
            ),
          ),
          const SizedBox(height: 30),

          // Upcoming Flights Header & View All
          AppDoubleText(
            bigText: "Upcoming Flights",
            smallText: "View all",
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const AllTicketsScreen()));
            },
          ),
          const SizedBox(height: 15),

          // Horizontal Scroll for Flights
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildFlightCard("NYC", "New-York", "LDN", "London", "8H 30M"),
                const SizedBox(width: 15),
                _buildFlightCard("DXB", "Dubai", "PAR", "Paris", "6H 15M"),
              ],
            ),
          ),
          const SizedBox(height: 30),

          // Hotels Header & View All
          AppDoubleText(
            bigText: "Hotels",
            smallText: "View all",
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const AllHotelsScreen()));
            },
          ),
          const SizedBox(height: 15),

          // Horizontal Scroll for Hotels
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildHotelHorizontalCard(
                  "Open Space",
                  "https://images.unsplash.com/photo-1590490360182-c33d57733427?auto=format&fit=crop&w=400&q=80",
                ),
                const SizedBox(width: 15),
                _buildHotelHorizontalCard(
                  "Global",
                  "https://images.unsplash.com/photo-1512453979798-5ea266f8880c?auto=format&fit=crop&w=400&q=80",
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildFlightCard(String fromCode, String fromCity, String toCode, String toCity, String duration) {
    return Container(
      width: 280,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), color: Colors.white),
      child: Column(
        children: [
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
                      children: const [
                        Text("1 MAY", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                        Text("Date", style: AppStyles.textStyleSmall),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: const [
                        Text("08:00 AM", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                        Text("Departure time", style: AppStyles.textStyleSmall),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: const [
                        Text("23", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                        Text("Number", style: AppStyles.textStyleSmall),
                      ],
                    ),
                  ],
                ),
              ),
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

  Widget _buildHotelHorizontalCard(String title, String imageUrl) {
    return Container(
      width: 180,
      height: 220,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppStyles.hotelBorderBlue, width: 4),
        image: DecorationImage(image: NetworkImage(imageUrl), fit: BoxFit.cover),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [Colors.transparent, Colors.black.withOpacity(0.7)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: const [0.6, 1.0],
          ),
        ),
        alignment: Alignment.bottomLeft,
        padding: const EdgeInsets.all(15),
        child: Text(
          title,
          style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}