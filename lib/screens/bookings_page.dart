import 'package:flutter/material.dart';

import '../widgets/mobile_widgets.dart';

class BookingsPage extends StatelessWidget {
  const BookingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
      children: const [
        TopBar(
          title: 'Bookings',
          subtitle: 'Simple upcoming and past appointment placeholders.',
        ),
        SizedBox(height: 18),
        BookingCard(
          title: 'Upcoming Appointment',
          clinic: 'Klinik Kesihatan Sentral',
          doctor: 'Dr. Aina Rahman',
          time: 'Tue, 9:30 AM',
          accent: Color(0xFF0EA5E9),
        ),
        SizedBox(height: 12),
        BookingCard(
          title: 'Queue Snapshot',
          clinic: 'Current estimate: 18 minutes',
          doctor: 'Token A-17',
          time: '3 patients ahead',
          accent: Color(0xFF10B981),
        ),
        SizedBox(height: 12),
        BookingCard(
          title: 'Past Visit',
          clinic: 'Vista Women and Child Clinic',
          doctor: 'Dr. Mei Lin',
          time: 'Jan 24, 2026',
          accent: Color(0xFF6366F1),
        ),
      ],
    );
  }
}
