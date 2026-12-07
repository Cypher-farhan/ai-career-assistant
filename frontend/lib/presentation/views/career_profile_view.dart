import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../view_models/career_profile_view_model.dart';
import '../widgets/profile_card.dart';
class CareerProfileView extends GetView<CareerProfileViewModel> {
  const CareerProfileView({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Career AI', style: TextStyle(fontWeight: FontWeight.bold)), actions: [IconButton(onPressed: controller.fetchProfile, icon: const Icon(Icons.refresh))]),
    body: SafeArea(child: Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 600), child: RefreshIndicator(onRefresh: controller.fetchProfile, child: ListView(physics: const AlwaysScrollableScrollPhysics(), padding: const EdgeInsets.all(20), children: [
      Container(padding: const EdgeInsets.all(24), decoration: BoxDecoration(borderRadius: BorderRadius.circular(24), gradient: const LinearGradient(colors: [Color(0xFF635BFF), Color(0xFF4338CA)])), child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Icon(Icons.auto_awesome, color: Colors.white, size: 32), SizedBox(height: 18), Text('Build your future\nwith AI.', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)), SizedBox(height: 12), Text('Your intelligent career companion.', style: TextStyle(color: Colors.white70))])),
      const SizedBox(height: 28), const Text('Career Profile', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)), const Text('Your professional journey starts here.'), const SizedBox(height: 18),
      Obx(() { if (controller.isLoading.value) return const Center(child: Padding(padding: EdgeInsets.all(32), child: CircularProgressIndicator())); if (controller.errorMessage.value.isNotEmpty) return Card(child: Padding(padding: const EdgeInsets.all(20), child: Column(children: [Text(controller.errorMessage.value), TextButton(onPressed: controller.fetchProfile, child: const Text('Try Again'))]))); final profile = controller.profile.value; return profile == null ? const Text('No profile available') : ProfileCard(profile: profile); }),
      const SizedBox(height: 20), Obx(() => FilledButton.icon(onPressed: controller.isLoading.value ? null : controller.fetchProfile, icon: const Icon(Icons.sync), label: const Text('Refresh Profile'))),
      const SizedBox(height: 30), const Text('Coming Next', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)), const SizedBox(height: 14),
      _feature(Icons.auto_awesome, 'AI Career Guidance', 'Personalized career recommendations'), _feature(Icons.description_outlined, 'Resume Analyzer', 'Improve your professional resume'), _feature(Icons.record_voice_over_outlined, 'Interview Preparation', 'Practice interview questions with AI'), _feature(Icons.insights, 'Skill Gap Analysis', 'Discover your next learning goals'),
    ]))))));
  Widget _feature(IconData icon, String title, String subtitle) => Card(color: Colors.white, elevation: 0, child: ListTile(leading: Icon(icon, color: const Color(0xFF635BFF)), title: Text(title), subtitle: Text(subtitle), trailing: const Icon(Icons.lock_outline, size: 18)));
}
