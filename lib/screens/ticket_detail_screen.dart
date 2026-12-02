import 'package:flutter/material.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:ticket_app/base/res/styles/app_styles.dart';

class TicketDetailScreen extends StatelessWidget {
  final Map<String, dynamic> ticket;

  const TicketDetailScreen({super.key, required this.ticket});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.bgColor,
      appBar: AppBar(
        title: const Text("Ticket Details"),
        backgroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Route header
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppStyles.primaryColor,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              children: [
                Text(
                  "${ticket["from"]} → ${ticket["to"]}",
                  style: AppStyles.headlineOne.copyWith(color: Colors.white),
                ),
                const SizedBox(height: 10),
                Text(
                  ticket["airline"],
                  style: AppStyles.textStyle.copyWith(color: Colors.white),
                ),
              ],
            ),
          ),
          const SizedBox(height: 25),

          // Info cards
          _InfoRow(label: "Date", value: ticket["date"]),
          _InfoRow(label: "Departure Time", value: ticket["time"]),
          _InfoRow(label: "Price", value: ticket["price"]),
          const SizedBox(height: 25),

          // Facilities
          const Text("Facilities", style: AppStyles.headlineTwo),
          const SizedBox(height: 12),
          const Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _Facility(icon: Icons.restaurant, label: "Meal"),
              _Facility(icon: Icons.wifi, label: "Wi-Fi"),
              _Facility(icon: Icons.luggage, label: "Baggage"),
              _Facility(
                  icon: Icons.airline_seat_recline_normal, label: "Seat"),
            ],
          ),
          const SizedBox(height: 30),

          // Book button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppStyles.primaryColor,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Booking confirmed!")),
                );
              },
              child: const Text(
                "Book Now",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppStyles.textStyle),
          Text(value, style: AppStyles.headlineThree),
        ],
      ),
    );
  }
}

class _Facility extends StatelessWidget {
  final IconData icon;
  final String label;

  const _Facility({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: AppStyles.primaryColor, size: 20),
          const SizedBox(width: 8),
          Text(label, style: AppStyles.textStyle),
        ],
      ),
    );
  }
}