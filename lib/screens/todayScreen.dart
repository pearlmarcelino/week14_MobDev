import 'package:material_ui/material_ui.dart';

import '../theme/theme.dart';

class TodayScreen extends StatelessWidget {
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Tuesday, Sep 29', style: textTheme.bodyMedium),
                  Text('Today’s Class', style: textTheme.headlineMedium),
                  const SizedBox(height: 4),
                  const Divider(),
                ],
              ),
            ),

            // Class list (takes the remaining space and scrolls if needed)
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: const [
                  ClassCard(
                    time: '8:00 AM',
                    subject: 'MATH',
                    room: 'Room 204',
                    isNow: true,
                  ),
                  SizedBox(height: 12),
                  ClassCard(
                    time: '10:00 AM',
                    subject: 'English',
                    room: 'Room 112',
                  ),
                  SizedBox(height: 12),
                  ClassCard(
                    time: '8:00 AM',
                    subject: 'Programming',
                    room: 'Room 306',
                  ),
                ],
              ),
            ),

            // Add Class button
            Padding(
              padding: const EdgeInsets.fromLTRB(32, 8, 32, 16),
              child: FilledButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.add, size: 28),
                label: const Text('Add Class'),
              ),
            ),

            const BottomMenu(),
          ],
        ),
      ),
    );
  }
}

class ClassCard extends StatelessWidget {
  const ClassCard({
    super.key,
    required this.time,
    required this.subject,
    required this.room,
    this.isNow = false,
  });

  final String time;
  final String subject;
  final String room;
  final bool isNow;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Stack(
      children: [
        // Bottom layer: the card
        Container(
          width: double.infinity,
          // Extra right padding keeps text clear of the "Now" badge
          padding: EdgeInsets.fromLTRB(10, 10, isNow ? 96 : 10, 10),
          decoration: BoxDecoration(
            color: isNow ? AppColors.lightPink : Colors.white,
            border: Border.all(color: AppColors.pink),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Container(
            padding: const EdgeInsets.only(left: 8),
            decoration: const BoxDecoration(
              border: Border(left: BorderSide(color: AppColors.pink, width: 2)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  time,
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.pink,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  subject,
                  style: textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(room, style: textTheme.bodyMedium),
              ],
            ),
          ),
        ),

        // Top layer: "Now" badge, centered vertically on the right
        if (isNow)
          const Positioned(
            top: 0,
            bottom: 0,
            right: 16,
            child: Center(child: NowBadge()),
          ),
      ],
    );
  }
}

class NowBadge extends StatelessWidget {
  const NowBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.pink,
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Text(
        'Now',
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
      ),
    );
  }
}

class BottomMenu extends StatelessWidget {
  const BottomMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Divider(),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 12),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Today',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColors.pink),
                ),
              ),
              Expanded(child: Text('Week', textAlign: TextAlign.center)),
              Expanded(child: Text('Profile', textAlign: TextAlign.center)),
            ],
          ),
        ),
      ],
    );
  }
}
