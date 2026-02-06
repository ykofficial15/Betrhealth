import 'package:demo_project/app/modules/home/views/home_view.dart';
import 'package:demo_project/components/mini_icon.dart';
import 'package:demo_project/core/colors.dart';
import 'package:demo_project/core/image_strings.dart';
import 'package:demo_project/core/responsive_sizes.dart';
import 'package:demo_project/core/strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:circle_nav_bar/circle_nav_bar.dart';
import '../controllers/bottom_navigation_controller.dart';

class BottomNavigationView extends GetView<BottomNavigationController> {
  const BottomNavigationView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: HomeView()),
      bottomNavigationBar: Obx(
        () => CircleNavBar(
          activeIcons: [
            Icon(Icons.person, color: Colors.deepPurple),
            Icon(Icons.home),
            Icon(Icons.add, color: Colors.white, size: 24.kh),
            Icon(Icons.favorite, color: Colors.deepPurple),
            Icon(Icons.abc),
          ],
          inactiveIcons: [
            MiniIcon(iconName: ImageConstants.home, text: StringConstants.home),
            MiniIcon(
              iconName: ImageConstants.goal,
              text: StringConstants.goals,
            ),
            MiniIcon(iconName: ImageConstants.home, text: StringConstants.home),
            MiniIcon(iconName: ImageConstants.feed, text: StringConstants.feed),
            MiniIcon(
              iconName: ImageConstants.setting,
              text: StringConstants.settings,
            ),
          ],
          color: Colors.white,
          circleColor: Colors.white,
          height: 70.kh,
          circleWidth: 64,

          onTap: (v) {
            // controller.updateIndex(v);
          },
          padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
          cornerRadius: BorderRadius.circular(26),

          elevation: 10,
          gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [ColorUtil.white, ColorUtil.white],
          ),
          circleGradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [ColorUtil.grade1, ColorUtil.grade2],
          ),
          activeIndex: controller.initialIndex.value,
        ),
      ),
    );
  }
}
