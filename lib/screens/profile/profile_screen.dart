import 'package:flutter/material.dart';
import '../../app/app_state.dart';
import '../auth/auth_screen.dart';
import '../../widgets/product_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final app = AppStateScope.of(context);
    final user = app.user;
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Profile',
            style: TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.w800,
              color: ink,
            ),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: const Color(0xFFE6F1EA),
                  child: Icon(
                    user == null ? Icons.person_outline : Icons.person,
                    color: brandGreen,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user?.name ?? 'Welcome to Uni Bites',
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          color: ink,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        user?.email ?? 'Sign in to save your profile',
                        style: const TextStyle(fontSize: 12, color: muted),
                      ),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: () {
                    if (user == null) {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const AuthScreen()),
                      );
                    } else {
                      app.signOut();
                    }
                  },
                  child: Text(
                    user == null ? 'Sign in' : 'Sign out',
                    style: const TextStyle(
                      color: brandGreen,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const _ProfileOption(
            icon: Icons.location_on_outlined,
            title: 'Pickup location',
            detail: 'Student Union',
          ),
          const _ProfileOption(
            icon: Icons.notifications_none,
            title: 'Notifications',
            detail: 'Order updates and offers',
          ),
          const _ProfileOption(
            icon: Icons.help_outline,
            title: 'Help and support',
            detail: 'We’re here to help',
          ),
          const SizedBox(height: 18),
          const Center(
            child: Text(
              'Uni Bites · First draft',
              style: TextStyle(color: muted, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileOption extends StatelessWidget {
  const _ProfileOption({
    required this.icon,
    required this.title,
    required this.detail,
  });
  final IconData icon;
  final String title, detail;
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 9),
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
    ),
    child: Row(
      children: [
        Icon(icon, color: brandGreen),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.w700, color: ink),
              ),
              const SizedBox(height: 3),
              Text(detail, style: const TextStyle(fontSize: 12, color: muted)),
            ],
          ),
        ),
        const Icon(Icons.chevron_right, color: muted),
      ],
    ),
  );
}
