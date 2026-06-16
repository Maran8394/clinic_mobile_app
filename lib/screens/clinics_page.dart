import 'package:flutter/material.dart';

import '../widgets/mobile_widgets.dart';

class ClinicsPage extends StatelessWidget {
  const ClinicsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
      children: const [
        TopBar(
          title: 'Clinics',
          subtitle: 'Browse active clinics and their specialists.',
        ),
        SizedBox(height: 18),
        SearchCard(),
        SizedBox(height: 18),
        ClinicCard(
          name: 'Klinik Kesihatan Sentral',
          address: 'Jalan Ampang, Kuala Lumpur',
          status: 'Open now',
          doctors: '12 doctors',
        ),
        SizedBox(height: 12),
        ClinicCard(
          name: 'North Point Family Care',
          address: 'Petaling Jaya, Selangor',
          status: 'Closes at 6:00 PM',
          doctors: '8 doctors',
        ),
        SizedBox(height: 12),
        ClinicCard(
          name: 'Vista Women and Child Clinic',
          address: 'Subang Jaya, Selangor',
          status: 'Next slot in 20 min',
          doctors: '5 doctors',
        ),
      ],
    );
  }
}
