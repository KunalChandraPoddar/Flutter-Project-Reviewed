import 'package:flutter/material.dart';

class ProfileScreen2 extends StatelessWidget {
  const ProfileScreen2({super.key});

  static const _avatarUrl = 'https://img.freepik.com/free-photo/close-up-portrait-lion_23-2150496589.jpg';

  @override
  Widget build(BuildContext context) {
    final TextStyle nameStyle = const TextStyle(
      fontSize: 22,
      fontWeight: FontWeight.bold,
    );
    final TextStyle subtitleStyle = TextStyle(
      fontSize: 16,
      color: Colors.grey[600],
    );

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(title: const Text('Profile')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: Container(
                padding: const EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey.shade300, width: 1),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withValues(alpha: 0.15),
                      blurRadius: 8,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 8),
                    ClipOval(
                      child: Material(
                        color: Colors.grey[200],
                        child: Ink.image(
                          image: NetworkImage(_avatarUrl),
                          fit: BoxFit.cover,
                          width: 120,
                          height: 120,
                          child: InkWell(
                            onTap: () {},
                            child: Semantics(label: 'Profile Picture'),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text('Kunal Chandra Poddar', style: nameStyle),
                    const SizedBox(height: 6),
                    Text('kunal@example.com', style: subtitleStyle),
                    const SizedBox(height: 24),

                    InfoCard(icon: Icons.group, title: 'Followers', value: '1200'),
                    InfoCard(icon: Icons.person_add, title: 'Following', value: '350'),
                    InfoCard(icon: Icons.article, title: 'Posts', value: '48'),

                    const SizedBox(height: 12),

                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          backgroundColor: Colors.blue,
                        ),
                        child: const Text('Edit Profile', style: TextStyle(fontSize: 18, color: Colors.white)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class InfoCard extends StatelessWidget {
  const InfoCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 18);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 2, spreadRadius: 0.2)],
      ),
      child: Row(
        children: [
          Icon(icon, size: 30, color: const Color.fromARGB(255, 156, 154, 154)),
          const SizedBox(width: 16),
          Text(title, style: textStyle),
          const Spacer(),
          Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
