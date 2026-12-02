import 'package:flutter/material.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:ticket_app/base/res/media.dart';
import 'package:ticket_app/base/res/styles/app_styles.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.bgColor,
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
        children: [
          // Avatar + name
          Center(
            child: Column(
              children: [
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: const DecorationImage(
                      image: AssetImage(AppMedia.logo),
                      fit: BoxFit.cover,
                    ),
                    border: Border.all(
                      color: AppStyles.primaryColor,
                      width: 3,
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                const Text("Dania Ramlan", style: AppStyles.headlineOne),
                const SizedBox(height: 5),
                Text("dniarmln05@email.com", style: AppStyles.textStyle),
              ],
            ),
          ),
          const SizedBox(height: 30),

          // Stats row
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _Stat(label: "Tickets", value: "12"),
              _Stat(label: "Hotels", value: "5"),
              _Stat(label: "Reviews", value: "12"),
            ],
          ),
          const SizedBox(height: 30),

          // Menu
          const _ProfileMenu(
            icon: FluentIcons.person_24_regular,
            label: "Edit Profile",
          ),
          const _ProfileMenu(
            icon: Icons.confirmation_number_outlined,
            label: "My Tickets",
          ),
          const _ProfileMenu(
            icon: FluentIcons.settings_24_regular,
            label: "Settings",
          ),
          const _ProfileMenu(
            icon: Icons.help_outline, // Changed to safe Material Icon
            label: "Help & Support",
          ),
          const _ProfileMenu(
            icon: Icons.logout, // Changed to safe Material Icon
            label: "Log Out",
            color: Colors.red,
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final String label;
  final String value;

  const _Stat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: AppStyles.headlineOne.copyWith(
            color: AppStyles.primaryColor,
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: AppStyles.textStyle),
      ],
    );
  }
}

class _ProfileMenu extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color? color;

  const _ProfileMenu({required this.icon, required this.label, this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Icon(icon, color: color ?? AppStyles.primaryColor),
        title: Text(
          label,
          style: AppStyles.textStyle.copyWith(
            color: color ?? AppStyles.textColor,
            fontWeight: FontWeight.w500,
          ),
        ),
        trailing: const Icon(Icons.chevron_right, color: Colors.grey),
        onTap: () {},
      ),
    );
  }
}