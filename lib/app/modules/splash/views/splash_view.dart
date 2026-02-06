import 'package:demo_project/components/common_image_view.dart';
import 'package:demo_project/core/image_strings.dart';
import 'package:demo_project/core/responsive_sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/splash_controller.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: AnimatedBuilder(
          animation: controller.animationController,
          builder: (context, child) {
            return Opacity(
              opacity: controller.fadeAnimation.value,
              child: Transform.scale(
                scale: controller.scaleAnimation.value,
                child: child,
              ),
            );
          },
          child: CommonImageView(
            height: 150.kh,
            width: 150.kw,
            fit: BoxFit.contain,
            imagePath: ImageConstants.logo,
          ),
        ),
      ),
    );
  }
}
