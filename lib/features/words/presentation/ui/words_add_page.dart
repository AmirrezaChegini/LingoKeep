import 'package:flutter/material.dart';
import 'package:lingo_keep/core/utils/my_localization.dart';
import 'package:lingo_keep/core/widgets/text_field/add_text_field.dart';
import 'package:get/get.dart';
import 'package:lingo_keep/features/words/presentation/controller/words_controller.dart';
import 'package:lingo_keep/features/words/presentation/ui/widgets/word_add_app_bar.dart';
import 'package:lingo_keep/features/words/presentation/ui/widgets/word_add_button.dart';

class WordsAddPage extends GetView<WordsController> {
  const WordsAddPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const WordAddAppBar(),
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
      controller: controller.wordController,
      title: context.translate.word,
      icon: Icons.mode_edit_outlined,
      hintText: context.translate.example,
      inputType: TextInputType.text,
      inputAction: TextInputAction.next,
    );
  }

  AddTextField _meaningField(BuildContext context) {
    return AddTextField(
      controller: controller.meaningController,
      title: context.translate.meaning,
      icon: Icons.translate,
      hintText: context.translate.example,
      inputType: TextInputType.multiline,
      inputAction: TextInputAction.newline,
      minLines: 1,
      maxLines: 5,
    );
  }

  Widget _button() {
    return WordAddButton(onTap: controller.submitButton);
  }
}
