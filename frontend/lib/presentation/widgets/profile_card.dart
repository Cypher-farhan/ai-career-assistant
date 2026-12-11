import 'package:flutter/material.dart';
import '../../data/models/career_profile_model.dart';
class ProfileCard extends StatelessWidget {
  final CareerProfileModel profile;
  const ProfileCard({super.key, required this.profile});
  @override
  Widget build(BuildContext context) => Card(child: Padding(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    ListTile(contentPadding: EdgeInsets.zero, leading: const CircleAvatar(child: Icon(Icons.person)), title: Text(profile.name, style: Theme.of(context).textTheme.titleLarge), subtitle: Text(profile.profession)),
    const Divider(), Text('Experience: ${profile.experience} years'), const SizedBox(height: 16),
    Text('Skills', style: Theme.of(context).textTheme.titleMedium), Wrap(spacing: 8, children: profile.skills.map((s) => Chip(label: Text(s))).toList()),
    const SizedBox(height: 16), Text('Target role: ${profile.targetRole}'), const SizedBox(height: 8), Text('Learning goal: ${profile.learningGoal}'),
  ])));
}
