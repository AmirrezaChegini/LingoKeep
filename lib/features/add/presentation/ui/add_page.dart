import 'package:flutter/material.dart';
import 'package:lingo_keep/core/utils/my_localization.dart';
import 'package:lingo_keep/core/widgets/text_field/add_text_field.dart';
import 'package:lingo_keep/features/add/presentation/controller/add_controller.dart';
import 'package:get/get.dart';
import 'package:lingo_keep/features/add/presentation/ui/widgets/add_app_bar.dart';
import 'package:lingo_keep/features/add/presentation/ui/widgets/add_button.dart';

class AddPage extends GetView<AddController> {
  const AddPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AddAppBar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            spacing: 25,
            children: [
              const SizedBox.shrink(),
              _wordField(context),
              _meaningField(context),
              const Spacer(),
              _button(),
              const SizedBox.shrink(),
            ],
          ),
        ),
      ),
    );
  }

  AddTextField _wordField(BuildContext context) {
    return AddTextField(
      title: context.translate.word,
      icon: Icons.mode_edit_outlined,
      hintText: context.translate.example,
      inputType: TextInputType.text,
      inputAction: TextInputAction.next,
    );
  }

  AddTextField _meaningField(BuildContext context) {
    return AddTextField(
      title: context.translate.meaning,
      icon: Icons.translate,
      hintText: context.translate.example,
      inputType: TextInputType.multiline,
      inputAction: TextInputAction.newline,
      minLines: 1,
      maxLines: 5,
    );
  }

  AddButton _button() {
    return const AddButton();
  }
}
