import 'package:material_ui/material_ui.dart';

import '../theme/theme.dart';

class ClassDetailScreen extends StatelessWidget {
  const ClassDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Visual only: no navigation logic
                    TextButton.icon(
                      onPressed: () {},
                      style: TextButton.styleFrom(padding: EdgeInsets.zero),
                      icon: const Icon(Icons.chevron_left, size: 20),
                      label: const Text('Back'),
                    ),
                    Text('Class Schedule', style: textTheme.headlineMedium),
                    const SizedBox(height: 4),
                    const Divider(),
                    const SizedBox(height: 16),
                    const ClassBanner(),
                    const SizedBox(height: 24),
                    const InfoTile(
                      icon: Icons.access_time,
                      label: 'Time',
                      value: '8:00 - 9:30 AM',
                    ),
                    const SizedBox(height: 10),
                    const InfoTile(
                      icon: Icons.meeting_room_outlined,
                      label: 'Room',
                      value: 'Room 402',
                    ),
                    const SizedBox(height: 10),
                    const InfoTile(
                      icon: Icons.person_outline,
                      label: 'Instructor',
                      value: 'Sir. EJ',
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(32, 8, 32, 24),
              child: FilledButton(onPressed: () {}, child: const Text('Edit')),
            ),
          ],
        ),
      ),
    );
  }
}

class ClassBanner extends StatelessWidget {
  const ClassBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Bottom layer: pink card with the class details
        Container(
          width: double.infinity,
          // Right padding keeps the text clear of the icon
          padding: const EdgeInsets.fromLTRB(16, 20, 110, 28),
          decoration: BoxDecoration(
            color: AppColors.pink,
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Class',
                style: TextStyle(color: Colors.white, fontSize: 13),
              ),
              Text(
                'Math',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  height: 1.2,
                ),
              ),
              Text(
                'Tuesday, 8:00-9:30AM',
                style: TextStyle(color: Colors.white, fontSize: 13),
              ),
            ],
          ),
        ),

        // Top layer: white math icon on the right, centered vertically
        Positioned(
          top: 0,
          bottom: 0,
          right: 20,
          child: Center(
            child: Image.asset(
              'assets/images/math.png',
              width: 70,
              height: 70,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ],
    );
  }
}

class InfoTile extends StatelessWidget {
  const InfoTile({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.lightPink,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: textTheme.bodySmall),
                Text(value, style: textTheme.titleMedium),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Icon(icon, color: AppColors.pink),
        ],
      ),
    );
  }
}
