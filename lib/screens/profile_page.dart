import 'package:flutter/material.dart';

import '../widgets/mobile_widgets.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
      children: const [
        TopBar(
          title: 'Profile',
          subtitle: 'Patient profile, history, and account preferences.',
        ),
        SizedBox(height: 18),
        ProfileHeader(),
        SizedBox(height: 18),
        ProfileInfoCard(),
        SizedBox(height: 12),
        ProfileMenuCard(),
      ],
    );
  }
}
