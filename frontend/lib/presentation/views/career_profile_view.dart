import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../view_models/career_profile_view_model.dart';
import '../widgets/profile_card.dart';
import 'edit_profile_view.dart';
class CareerProfileView extends GetView<CareerProfileViewModel> {
  const CareerProfileView({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('AI Career Assistant')), body: SafeArea(child: Obx(() {
    if (controller.isLoading.value) return const Center(child: CircularProgressIndicator());
    final profile = controller.profile.value;
    final busy = controller.isSaving.value;
    if (controller.error.value.isNotEmpty) return Center(child: Padding(padding: const EdgeInsets.all(24), child: Column(mainAxisSize: MainAxisSize.min, children: [const Icon(Icons.cloud_off, size: 48), const Text('Unable to load profile'), Text(controller.error.value), FilledButton(onPressed: controller.fetchProfile, child: const Text('Try again'))])));
    if (profile == null) return Center(child: Padding(padding: const EdgeInsets.all(24), child: Column(mainAxisSize: MainAxisSize.min, children: [
      const Icon(Icons.person_add_alt_1, size: 64), const SizedBox(height: 16),
      const Text('No profile found'), const SizedBox(height: 8),
      const Text('Create your profile to start your AI career journey.'),
      const SizedBox(height: 16), FilledButton.icon(onPressed: busy ? null : () => Get.to(() => const EditProfileView()), icon: const Icon(Icons.add), label: const Text('Create profile')),
      TextButton(onPressed: busy ? null : controller.fetchProfile, child: const Text('Refresh')),
    ])));
    return RefreshIndicator(onRefresh: controller.fetchProfile, child: ListView(physics: const AlwaysScrollableScrollPhysics(), padding: const EdgeInsets.all(20), children: [
      Container(padding: const EdgeInsets.all(24), decoration: BoxDecoration(color: const Color(0xff635bff), borderRadius: BorderRadius.circular(20)), child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Icon(Icons.auto_awesome, color: Colors.white), SizedBox(height: 12), Text('Build your future with AI', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)), Text('Your personalized career journey', style: TextStyle(color: Colors.white70))])),
      const SizedBox(height: 20), ProfileCard(profile: profile), const SizedBox(height: 16), FilledButton.icon(onPressed: busy ? null : () => Get.to(() => EditProfileView(profile: profile)), icon: const Icon(Icons.edit), label: const Text('Edit career profile')),
      const SizedBox(height: 8), OutlinedButton.icon(
        onPressed: busy ? null : () async {
          final confirmed = await showDialog<bool>(context: context, builder: (ctx) => AlertDialog(
            title: const Text('Delete profile?'), content: const Text('Your current career profile will be deleted.'),
            actions: [TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')), TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Delete'))],
          ));
          if (confirmed == true) await controller.deleteProfile();
        }, icon: const Icon(Icons.delete_outline), label: const Text('Delete profile')),
      if (busy) const LinearProgressIndicator(),
      const SizedBox(height: 24), const Text('Coming next'), const ListTile(leading: Icon(Icons.lock_outline), title: Text('AI Career Roadmap'), subtitle: Text('Available in a future lesson')),
    ]));
  })));
}
