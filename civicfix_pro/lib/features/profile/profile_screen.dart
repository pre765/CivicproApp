import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.neutralWhite,
      appBar: AppBar(
        title: const Text('Citizen Profile', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const CircleAvatar(
            radius: 50,
            backgroundColor: AppTheme.saffronCore,
            child: Icon(Icons.person, size: 50, color: Colors.white),
          ),
          const SizedBox(height: 16),
          const Center(
            child: Text('Aarav Singh', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          ),
          const Center(child: Text('Verified via Aadhaar ✅', style: TextStyle(color: AppTheme.greenCore))),
          const SizedBox(height: 32),
          
          GlassContainer(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.language, color: AppTheme.saffronCore),
                  title: const Text('Language'),
                  trailing: const Text('English / Hindi / Tamil'),
                  onPressed: () {},
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.notifications_active, color: AppTheme.saffronCore),
                  title: const Text('Push Notifications'),
                  trailing: Switch(value: true, onChanged: (v) {}, activeColor: AppTheme.greenCore),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.feedback, color: AppTheme.saffronCore),
                  title: const Text('Send Feedback'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onPressed: () {},
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.logout, color: Colors.red),
                  title: const Text('Logout', style: TextStyle(color: Colors.red)),
                  onPressed: () {},
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
