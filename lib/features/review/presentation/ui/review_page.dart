import 'package:flutter/material.dart';
import 'package:lingo_keep/features/review/presentation/controller/review_controller.dart';
import 'package:get/get.dart';

class ReviewPage extends GetView<ReviewController> {
  const ReviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text('Review Page')));
  }
}
