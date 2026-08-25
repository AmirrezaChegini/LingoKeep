import 'package:flutter/material.dart';
import 'package:lingo_keep/common_ui/resources/my_assets.dart';
import 'package:lingo_keep/common_ui/resources/my_text_style.dart';
import 'package:lingo_keep/core/utils/my_localization.dart';
import 'package:lingo_keep/core/widgets/gap.dart';

class EmptyState extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          20.0.gapHeight,
          const Image(
            image: AssetImage(MyAssets.empty),
            height: 250,
            width: 250,
            fit: BoxFit.cover,
          ),
          50.0.gapHeight,
          Text(
            context.translate.empty_title,
            textAlign: TextAlign.center,
            style: MyTextStyle.bold.copyWith(fontSize: 26),
          ),
          16.0.gapHeight,
          Text(
            context.translate.empty_desc,
            textAlign: TextAlign.center,
            style: MyTextStyle.regular.copyWith(fontSize: 17),
          ),
        ],
      ),
    );
  }
}
