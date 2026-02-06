import 'package:demo_project/components/common_image_view.dart';
import 'package:demo_project/components/mini_icon.dart';
import 'package:demo_project/core/colors.dart';
import 'package:demo_project/core/image_strings.dart';
import 'package:demo_project/core/responsive_sizes.dart';
import 'package:demo_project/core/strings.dart';
import 'package:demo_project/core/texts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        foregroundColor: ColorUtil.transparent,
        backgroundColor: ColorUtil.transparent,
        surfaceTintColor: ColorUtil.transparent,
        leadingWidth: 100.kw,
        leading: Row(
          children: [
            20.kwidthBox,
            Container(
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: ColorUtil.fieldBg,
              ),
              child: CommonImageView(
                height: 44.kh,
                width: 44.kw,
                imagePath: ImageConstants.avatar,
              ),
            ),
          ],
        ),
        title: Text(
          StringConstants.dashboard,
          style: TextStyleUtil.k20genSans600(),
        ),
        actions: [
          Row(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 6.kw,
                      vertical: 2.kh,
                    ),
                    decoration: BoxDecoration(
                      color: ColorUtil.fieldBg,
                      borderRadius: BorderRadius.circular(6.kh),
                    ),
                    child: Row(
                      children: [
                        MiniIcon(iconName: ImageConstants.coin),
                        5.kwidthBox,
                        Text(
                          StringConstants.coins,
                          style: TextStyleUtil.k16genSans500(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              5.kwidthBox,
              MiniIcon(iconName: ImageConstants.notification),
              20.kwidthBox,
            ],
          ),
        ],
      ),
      body: ListView(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: 6.kh, horizontal: 20.kw),
            child: Text(
              StringConstants.welcome,
              style: TextStyleUtil.k20genSans600(),
            ),
          ),
          20.kheightBox,
          Container(
            margin: EdgeInsets.symmetric(horizontal: 20.kw),
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(19.kh),
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [ColorUtil.grade1, ColorUtil.grade2],
              ),
            ),
            child: Row(
              children: [
                CommonImageView(
                  height: 44.kh,
                  width: 44.kw,
                  imagePath: ImageConstants.gift,
                ),
                10.kwidthBox,
                Expanded(
                  child: Text(
                    StringConstants.tapToRedeem,
                    style: TextStyleUtil.k20genSans600(),
                  ),
                ),
                10.kwidthBox,
                Icon(Icons.arrow_forward_ios, color: ColorUtil.white),
              ],
            ),
          ),
          20.kheightBox,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              StringConstants.yourProgress,
              style: TextStyleUtil.k20genSans600(),
            ),
          ),
          10.kheightBox,
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                20.kwidthBox,
                _progressItem('Active Goals', '10', ImageConstants.miniGoal),
                20.kwidthBox,
                _progressItem('Coins Earned', '500', ImageConstants.coins),
                20.kwidthBox,
                _progressItem('Badges', '10', ImageConstants.badges),
                20.kwidthBox,
              ],
            ),
          ),
          20.kheightBox,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  StringConstants.onGoingBets,
                  style: TextStyleUtil.k20genSans600(),
                ),
                Container(
                  padding: EdgeInsets.all(7.kh),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: ColorUtil.glassWhite,
                  ),
                  child: MiniIcon(iconName: ImageConstants.arrowRight),
                ),
              ],
            ),
          ),
          10.kheightBox,
          SizedBox(
            height: 410.kh,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 5,
              itemBuilder: (context, index) {
                return betCard();
              },
            ),
          ),
          20.kheightBox,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  StringConstants.community,
                  style: TextStyleUtil.k20genSans600(),
                ),
                Container(
                  padding: EdgeInsets.all(7.kh),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: ColorUtil.glassWhite,
                  ),
                  child: MiniIcon(iconName: ImageConstants.arrowRight),
                ),
              ],
            ),
          ),
          10.kheightBox,
          SizedBox(
            height: 100.kh,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                20.kwidthBox,
                _community(
                  title: StringConstants.looseWeight,
                  image: ImageConstants.loose,
                ),
                20.kwidthBox,
                _community(
                  title: StringConstants.lift,
                  image: ImageConstants.lift,
                ),
                20.kwidthBox,
                _community(
                  title: StringConstants.strength,
                  image: ImageConstants.strength,
                ),
                20.kwidthBox,
                _community(
                  title: StringConstants.cycle,
                  image: ImageConstants.cycle,
                ),
                20.kwidthBox,
                _community(
                  title: StringConstants.lift,
                  image: ImageConstants.lift,
                ),
                20.kwidthBox,
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _progressItem(String value, String label, String icon) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 8.kh, horizontal: 16.kw),
        decoration: BoxDecoration(
          color: ColorUtil.fieldBg,
          borderRadius: BorderRadius.circular(16.kh),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            MiniIcon(iconName: icon),
            Text(value, style: TextStyleUtil.genSans500(fontSize: 13.kh)),
            6.kheightBox,
            Text(label, style: TextStyleUtil.k22genSans500()),
          ],
        ),
      ),
    );
  }

  Widget _community({required String title, required String image}) {
    return Column(
      children: [
        Container(
          height: 70.kh,
          padding: EdgeInsets.all(11),
          decoration: BoxDecoration(
            color: ColorUtil.fieldBg,
            borderRadius: BorderRadius.circular(19.kh),
            border: Border.all(
              color: ColorUtil.borderColor.withValues(alpha: 0.2),
            ),
          ),
          child: CommonImageView(fit: BoxFit.contain, svgPath: image),
        ),
        5.kheightBox,
        Text(title, style: TextStyleUtil.k12genSans400()),
      ],
    );
  }

  Widget betCard() {
    return Container(
      width: 347.kw,
      margin: EdgeInsets.only(left: 20.kw),
      padding: EdgeInsets.all(14.kh),
      decoration: BoxDecoration(
        color: ColorUtil.fieldBg,
        borderRadius: BorderRadius.circular(26.kh),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: ColorUtil.glassWhite,
                  shape: BoxShape.circle,
                ),
                child: CommonImageView(
                  height: 40.kh,
                  width: 40.kw,
                  imagePath: ImageConstants.avatar,
                ),
              ),
              10.kwidthBox,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Alex Watson", style: TextStyleUtil.k16genSans600()),
                  Text(
                    StringConstants.looseWeight,
                    style: TextStyleUtil.genSans500(
                      fontSize: 13.kh,
                      color: Color(0xFFCACACC),
                    ),
                  ),
                ],
              ),
            ],
          ),

          10.kheightBox,

          Container(
            padding: EdgeInsets.all(12.kh),
            decoration: BoxDecoration(
              color: Color(0xFFF5F6FA).withValues(alpha: 0.04),
              borderRadius: BorderRadius.circular(18.kh),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.kw,
                        vertical: 6.kh,
                      ),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [ColorUtil.grade1, ColorUtil.grade2],
                        ),
                        borderRadius: BorderRadius.circular(10.kh),
                      ),
                      child: Text(
                        "Predicted Success Odds 60%",
                        style: TextStyleUtil.genSans600(fontSize: 10.kh),
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 5.kw,
                        vertical: 5.kh,
                      ),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [ColorUtil.grade1, ColorUtil.grade2],
                        ),
                        borderRadius: BorderRadius.circular(6.kh),
                      ),
                      child: CommonImageView(
                        height: 16.kh,
                        width: 16.kw,
                        svgPath: ImageConstants.leaderBoard,
                      ),
                    ),
                  ],
                ),
                10.kheightBox,
                Text("Slim Down Thighs", style: TextStyleUtil.k14genSans500()),
                6.kheightBox,
                Text(
                  "You’ve challenged yourself to lose 10 pounds this month. "
                  "Based on your fitness data, Coach Sandow AI predicts you have a 70% chance.",
                  style: TextStyleUtil.k12genSans400(),
                ),
                8.kheightBox,

                Wrap(
                  spacing: 6.kw,
                  runSpacing: 6.kh,
                  children: [
                    _betChip("1 Month Bet old"),
                    _betChip("Daily Steps 8000"),
                    _betChip("Feeling : G"),
                    _betChip("Wager : 10c"),
                    _betChip("Target Value : 3kg"),
                    _betChip("Lose Weight : 10kg Chance"),
                  ],
                ),
              ],
            ),
          ),

          const Spacer(),

          Row(
            children: [
              Expanded(
                child: _betButton(
                  text: "Place Bet",
                  colors: [Color(0xFFE54312), Color(0xFFDE292F)],
                ),
              ),
              12.kwidthBox,
              Expanded(
                child: _betButton(
                  text: "Bet Against",
                  colors: [Color(0xFF0096E6), Color(0xFF247CDF)],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _betChip(String text) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.kw, vertical: 6.kh),
      decoration: BoxDecoration(
        color: ColorUtil.scaffoldBg,
        borderRadius: BorderRadius.circular(10.kh),
      ),
      child: Text(text, style: TextStyleUtil.genSans500(fontSize: 11.kh)),
    );
  }

  Widget _betButton({required String text, required List<Color> colors}) {
    return Container(
      height: 32.kh,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: colors),
        borderRadius: BorderRadius.circular(10.kh),
      ),
      child: Text(
        text,
        style: TextStyleUtil.k12genSans500(color: ColorUtil.white),
      ),
    );
  }
}
