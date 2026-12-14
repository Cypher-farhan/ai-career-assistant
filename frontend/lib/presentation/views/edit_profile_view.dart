import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/career_profile_model.dart';
import '../view_models/career_profile_view_model.dart';
class EditProfileView extends StatefulWidget {
  final CareerProfileModel? profile;
  const EditProfileView({super.key, this.profile});
  @override
  State<EditProfileView> createState() => _EditProfileViewState();
}
class _EditProfileViewState extends State<EditProfileView> {
  final form = GlobalKey<FormState>();
  final vm = Get.find<CareerProfileViewModel>();
  late final TextEditingController name, profession, experience, target, goal;
  final skill = TextEditingController();
  late final List<String> skills;
  @override
  void initState() { super.initState(); final p = widget.profile ?? const CareerProfileModel(name:'', profession:'', experience:0, skills:[], targetRole:'', learningGoal:''); name = TextEditingController(text:p.name); profession = TextEditingController(text:p.profession); experience = TextEditingController(text:p.experience.toString()); target = TextEditingController(text:p.targetRole); goal = TextEditingController(text:p.learningGoal); skills = [...p.skills]; }
  @override
  void dispose() { for (final c in [name, profession, experience, target, goal, skill]) { c.dispose(); } super.dispose(); }
  void addSkill() { final s = skill.text.trim(); if (s.isNotEmpty && !skills.contains(s)) { setState(() => skills.add(s)); } skill.clear(); }
  Future<void> save() async {
    if (!form.currentState!.validate()) return;
    addSkill();
    final ok = await vm.saveProfile(CareerProfileModel(name:name.text.trim(), profession:profession.text.trim(), experience:double.parse(experience.text.trim()), skills:[...skills], targetRole:target.text.trim(), learningGoal:goal.text.trim()), creating: widget.profile == null);
    if (ok && mounted) { Navigator.of(context).pop(); Get.snackbar('Success', 'Profile saved successfully'); }
  }
  Widget field(String label, TextEditingController c, {String? Function(String?)? validator, TextInputType? keyboard}) => Padding(padding: const EdgeInsets.only(bottom:16), child: TextFormField(controller:c, decoration:InputDecoration(labelText:label), validator:validator, keyboardType:keyboard));
  String? requiredText(String? s) => (s?.trim().length ?? 0) < 2 ? 'Enter at least 2 characters' : null;
  @override
  Widget build(BuildContext context) => Obx(() => Scaffold(appBar:AppBar(title:Text(widget.profile == null ? 'Create career profile' : 'Edit career profile')), body:SafeArea(child:Form(key:form, child:ListView(padding:const EdgeInsets.all(20), children:[
    Text('Tell us about yourself', style:Theme.of(context).textTheme.headlineSmall), const SizedBox(height:20),
    field('Full name',name,validator:requiredText), field('Profession',profession,validator:requiredText),
    field('Experience (years)',experience,keyboard:const TextInputType.numberWithOptions(decimal:true),validator:(s){final n=double.tryParse(s?.trim() ?? ''); return n==null || !n.isFinite || n<0 || n>60 ? 'Enter experience between 0 and 60' : null;}),
    Row(children:[Expanded(child:TextField(controller:skill,decoration:const InputDecoration(labelText:'Add skill'),onSubmitted:(_)=>addSkill())), IconButton(onPressed:addSkill,icon:const Icon(Icons.add_circle_outline))]),
    Wrap(spacing:8,children:skills.map((s)=>InputChip(label:Text(s),onDeleted:()=>setState(()=>skills.remove(s)))).toList()), const SizedBox(height:16),
    field('Target role',target), field('Learning goal',goal),
    FilledButton(onPressed:vm.isSaving.value ? null : save,child:vm.isSaving.value ? const SizedBox(width:20,height:20,child:CircularProgressIndicator(strokeWidth:2)) : const Text('Save career profile')),
  ])))));
}
