import 'package:flutter/material.dart';
import '../../data/models/career_profile_model.dart';
import '../../core/theme/app_theme.dart';
class ProfileCard extends StatelessWidget {
  final CareerProfileModel profile;
  const ProfileCard({super.key, required this.profile});
  @override
  Widget build(BuildContext context) => Card(color: Colors.white, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)), child: Padding(padding: const EdgeInsets.all(22), child: Column(children: [
    ListTile(contentPadding: EdgeInsets.zero, leading: const CircleAvatar(radius: 28, child: Icon(Icons.person_outline)), title: Text(profile.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)), subtitle: Text(profile.profession)),
    const Divider(),
    ListTile(contentPadding: EdgeInsets.zero, leading: const Icon(Icons.work_outline, color: AppTheme.primaryColor), title: const Text('Experience'), trailing: Text('${profile.experience.toStringAsFixed(profile.experience % 1 == 0 ? 0 : 1)} years')),
    ListTile(contentPadding: EdgeInsets.zero, leading: const Icon(Icons.code, color: AppTheme.primaryColor), title: const Text('Profession'), subtitle: Text(profile.profession)),
  ])));
}
